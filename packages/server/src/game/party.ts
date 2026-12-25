import log from '@kaetram/common/util/log';
import Utils from '@kaetram/common/util/utils';
import { Modules, Opcodes } from '@kaetram/common/network';
import { PartyPacket } from '@kaetram/common/network/impl';

import type Player from './entity/character/player/player';
import type { PartyPacketData } from '@kaetram/common/network/impl/party';

/**
 * A group of players that fight together. Depending on the rules set by the leader the members
 * share the experience of their hits, and take turns at receiving the drops of their kills.
 */

export default class Party {
    // The members are stored in the order in which they joined.
    public members: Player[] = [];

    public sharedExperience = false;
    public lootMode: Modules.LootMode = Modules.LootMode.FreeForAll;

    private lastRulesChange = 0;

    // The member that received the most recent drops when they take turns.
    private lastReceiver?: Player;

    // Responses to the ongoing ready check.
    private readyCheck?: Map<Player, boolean>;
    private readyTimeout?: NodeJS.Timeout;

    public constructor(public leader: Player) {
        this.add(leader);
    }

    /**
     * Adds a player to the party and lets the other members know.
     * @param player The player that is joining the party.
     */

    public add(player: Player): void {
        this.members.push(player);

        player.party = this;

        this.update();

        if (player !== this.leader) this.announce(`${this.getName(player)} 加入了队伍。`);
    }

    /**
     * Removes a player from the party. If the leader is the one that leaves then the
     * member who's been in the party for the longest time takes over.
     * @param player The player that is leaving the party.
     * @param kicked Whether the player was removed by the leader.
     */

    public remove(player: Player, kicked = false): void {
        let index = this.members.indexOf(player);

        if (index === -1) return;

        /**
         * Picking the next receiver is based on the previous one, so if it's them who leaves then
         * we go back by one member such that it's still the turn of the member after them.
         */

        if (this.lastReceiver === player)
            this.lastReceiver =
                this.members.at(index - 1) === player ? undefined : this.members.at(index - 1);

        this.members.splice(index, 1);

        player.party = undefined;

        // An update without members lets the client know that it's no longer in a party.
        player.send(new PartyPacket(Opcodes.Party.Update, {}));

        // Nobody is left in the party.
        if (this.members.length === 0) return this.clearReadyCheck();

        this.announce(`${this.getName(player)} ${kicked ? '被请出了队伍' : '离开了队伍'}。`);

        if (this.leader === player) {
            [this.leader] = this.members;

            this.announce(`${this.getName(this.leader)} 现在是队长。`);
        }

        // We may have been waiting on the player that has just left.
        this.readyCheck?.delete(player);
        this.checkResponses();

        this.update();
    }

    /**
     * Hands the leadership of the party over to another member.
     * @param player The member that we are promoting.
     */

    public promote(player: Player): void {
        if (player === this.leader || !this.has(player)) return;

        this.leader = player;

        this.announce(`${this.getName(player)} 现在是队长。`);
        this.update();
    }

    /**
     * Updates how the experience and the drops are shared in the party.
     * @param sharedExperience Whether the experience of a hit is split between the members.
     * @param lootMode Determines who receives the drops.
     * @returns Whether the rules have been changed.
     */

    public setRules(sharedExperience: boolean, lootMode: Modules.LootMode): boolean {
        // Prevent the leader from confusing everyone by toggling the rules back and forth.
        if (Date.now() - this.lastRulesChange < Modules.Constants.PARTY_RULES_COOLDOWN)
            return false;

        if (typeof Modules.LootMode[lootMode] !== 'string') return false;

        this.lastRulesChange = Date.now();

        this.sharedExperience = sharedExperience;
        this.lootMode = lootMode;

        this.update();

        return true;
    }

    /**
     * Asks all the members whether they are ready. The leader is the one asking so
     * they automatically count as ready.
     */

    public startReadyCheck(): void {
        if (this.readyCheck) return;

        this.readyCheck = new Map([[this.leader, true]]);

        this.readyTimeout = setTimeout(
            () => this.finishReadyCheck(),
            Modules.Constants.PARTY_READY_DURATION
        );

        this.send(Opcodes.Party.Ready, {
            username: this.leader.username,
            duration: Modules.Constants.PARTY_READY_DURATION
        });

        this.update();
        this.checkResponses();
    }

    /**
     * Stores the response of a member to the ready check.
     * @param player The member that is responding.
     * @param ready Whether or not the member is ready.
     */

    public respond(player: Player, ready: boolean): void {
        if (!this.readyCheck || !this.has(player)) return;

        this.readyCheck.set(player, ready);

        this.update();
        this.checkResponses();
    }

    /**
     * There is no need to wait for the time to run out once every member has responded.
     */

    private checkResponses(): void {
        if (this.members.every((member) => this.readyCheck?.has(member))) this.finishReadyCheck();
    }

    /**
     * Concludes the ready check and shows the result to the party. Members
     * that haven't responded are considered to not be ready.
     */

    private finishReadyCheck(): void {
        if (!this.readyCheck) return;

        let waiting = this.members.filter((member) => !this.readyCheck!.get(member)),
            ready = this.members.length - waiting.length;

        this.clearReadyCheck();

        this.announce(
            waiting.length === 0
                ? `${ready} 人全部准备好了！`
                : `${ready} 人准备好了，${waiting.length} 人还没好：${waiting
                      .map((member) => this.getName(member))
                      .join('、')}。`
        );

        this.update();
    }

    /**
     * Stops the ready check without a result.
     */

    private clearReadyCheck(): void {
        clearTimeout(this.readyTimeout);

        this.readyCheck = undefined;
        this.readyTimeout = undefined;
    }

    /**
     * Splits the experience of a hit between the members that take part in the fight. The more
     * of them there are, the more experience there is to share.
     * @param player The player that dealt the damage.
     * @param experience The amount of experience the hit is worth.
     * @returns The members that receive experience, and how much each of them gets.
     */

    public splitExperience(
        player: Player,
        experience: number
    ): { members: Player[]; share: number } {
        if (!this.sharedExperience) return { members: [player], share: experience };

        let members = this.getParticipants(player),
            bonuses = Modules.Constants.PARTY_EXPERIENCE_BONUS,
            bonus = bonuses[Math.min(members.length, bonuses.length) - 1];

        return { members, share: (experience * bonus) / members.length };
    }

    /**
     * Determines which member gets the drops of a kill. When everyone is allowed to pick them up
     * then this is about the drops that cannot be shared, which go to the player with the kill.
     * @param player The player that killed the mob.
     * @returns The member that receives the drops.
     */

    public getReceiver(player: Player): Player {
        let receiver = player;

        switch (this.lootMode) {
            case Modules.LootMode.RoundRobin: {
                let participants = this.getParticipants(player),
                    last = this.lastReceiver ? this.members.indexOf(this.lastReceiver) : -1;

                // The next participant after the last receiver, start over if there's none.
                receiver =
                    participants.find((member) => this.members.indexOf(member) > last) ||
                    participants[0];

                this.lastReceiver = receiver;
                break;
            }

            case Modules.LootMode.Random: {
                let participants = this.getParticipants(player);

                receiver = participants[Utils.randomInt(0, participants.length - 1)];
                break;
            }

            default: {
                return receiver;
            }
        }

        this.announce(`这次的掉落归 ${this.getName(receiver)}。`);

        return receiver;
    }

    /**
     * Finds the members that count towards a kill, those are the only ones that
     * experience and drops are shared with.
     * @param player The player that is fighting the mob.
     * @returns The members (including the player) in the order in which they joined.
     */

    public getParticipants(player: Player): Player[] {
        return this.members.filter(
            (member) => member === player || this.isParticipant(player, member)
        );
    }

    /**
     * Checks that a member actually takes part in the fights of a player.
     * @param player The player that is fighting the mob.
     * @param member The member that we are checking.
     * @returns Whether the member counts towards the kill.
     */

    private isParticipant(player: Player, member: Player): boolean {
        if (member.isDead() || member.minigame !== player.minigame) return false;

        if (player.getDistance(member) > Modules.Constants.PARTY_SHARE_DISTANCE) return false;

        if (Date.now() - member.lastCombatActivity > Modules.Constants.PARTY_SHARE_ACTIVITY)
            return false;

        // The lower level has to be at least two thirds of the higher one.
        return Math.min(player.level, member.level) * 3 >= Math.max(player.level, member.level) * 2;
    }

    /**
     * Sends a chat message to all the members.
     * @param player The member that is sending the message.
     * @param message The contents of the message.
     */

    public chat(player: Player, message: string): void {
        log.debug(`[Party] [${player.username}] ${message}`);

        let packet = new PartyPacket(Opcodes.Party.Chat, { username: player.username, message });

        for (let member of this.members)
            if (!member.friends.hasBlocked(player.username)) member.send(packet);
    }

    /**
     * Displays a message from the game in the chat of the party.
     * @param message The contents of the message.
     */

    public announce(message: string): void {
        this.send(Opcodes.Party.Chat, { message });
    }

    /**
     * Synchronizes the information about the party with all the members.
     */

    public update(): void {
        this.send(Opcodes.Party.Update, {
            members: this.members.map((member) => ({
                username: member.username,
                level: member.level,
                ready: this.readyCheck?.get(member)
            })),
            leader: this.leader.username,
            sharedExperience: this.sharedExperience,
            lootMode: this.lootMode
        });
    }

    /**
     * Sends a packet to every member of the party.
     * @param opcode The type of party packet we are sending.
     * @param data The data that the packet contains.
     */

    private send(opcode: Opcodes.Party, data: PartyPacketData): void {
        for (let member of this.members) member.send(new PartyPacket(opcode, data));
    }

    /**
     * @param player The player that we are looking for.
     * @returns Whether the player is a member of the party.
     */

    public has(player: Player): boolean {
        return this.members.includes(player);
    }

    /**
     * @param username The username of the member that we are looking for.
     * @returns The member with the username if there is one.
     */

    public getMember(username: string): Player | undefined {
        return this.members.find((member) => member.username === username?.toLowerCase());
    }

    /**
     * @returns Whether the party has reached the maximum amount of members.
     */

    public isFull(): boolean {
        return this.members.length >= Modules.Constants.MAX_PARTY_MEMBERS;
    }

    /**
     * @param player The player whose name we want to display.
     * @returns The formatted name of the player.
     */

    private getName(player: Player): string {
        return Utils.formatName(player.username);
    }
}
