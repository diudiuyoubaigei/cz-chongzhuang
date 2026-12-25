import Party from '../game/party';

import Utils from '@kaetram/common/util/utils';
import Filter from '@kaetram/common/util/filter';
import { Modules, Opcodes } from '@kaetram/common/network';
import { PartyPacket } from '@kaetram/common/network/impl';

import type Player from '../game/entity/character/player/player';

interface Invite {
    party: Party;
    inviter: Player;
    timestamp: number;
    answered: boolean;
}

/**
 * Checks and handles everything that players want to do with their parties. The parties
 * themselves are only stored on their members, once nobody's left in one it's gone.
 */

export default class Parties {
    // The invites each player has received, by the username of the inviter.
    private invites: WeakMap<Player, Map<string, Invite>> = new WeakMap();

    /**
     * Creates a party with the player as its leader.
     * @param player The player that is creating the party.
     */

    public create(player: Player): void {
        if (player.party) return player.notify('你已经在队伍里了。');
        if (player.isSelfReliant()) return player.notifySelfReliant();

        new Party(player);
    }

    /**
     * Invites another player to the party. If the player isn't in a party
     * then one is created once we know that the invite goes through.
     * @param player The player that is sending the invite.
     * @param target The player that is being invited.
     */

    public invite(player: Player, target?: Player): void {
        if (!target?.isPlayer()) return player.notify('附近没有这个玩家。');

        if (target === player) return player.notify('不能邀请自己。');

        if (player.isSelfReliant()) return player.notifySelfReliant();

        if (player.isBlocked(target, '组队')) return;

        if (player.party && player.party.leader !== player)
            return player.notify('只有队长可以邀请别人。');

        if (player.party?.isFull())
            return player.notify(`队伍满了，最多 ${Modules.Constants.MAX_PARTY_MEMBERS} 人。`);

        let name = Utils.formatName(target.username);

        if (player.getDistance(target) > Modules.Constants.PARTY_INVITE_DISTANCE)
            return player.notify(`${name} 离你太远了，走近一点再邀请。`);

        if (player.inCombat()) return player.notify('战斗中不能邀请别人。');
        if (target.inCombat()) return player.notify(`${name} 正在战斗，等一下再邀请。`);

        if (target.party) return player.notify(`${name} 已经在队伍里了。`);
        if (target.isSelfReliant()) return target.refuse(player, '组队');
        if (!target.partyInvites) return player.notify(`${name} 不接受组队邀请。`);

        let invites = this.getInvites(target),
            previous = invites.get(player.username);

        if (previous && Date.now() - previous.timestamp < Modules.Constants.PARTY_INVITE_COOLDOWN)
            return player.notify(`刚邀请过 ${name}，过 30 秒再试。`);

        if (!player.party) this.create(player);

        invites.set(player.username, {
            party: player.party!,
            inviter: player,
            timestamp: Date.now(),
            answered: false
        });

        target.send(
            new PartyPacket(Opcodes.Party.Invite, {
                username: player.username,
                duration: Modules.Constants.PARTY_INVITE_DURATION
            })
        );

        player.notify(`已邀请 ${name} 加入队伍。`);
    }

    /**
     * Accepts the invite of another player and joins their party.
     * @param player The player that is accepting the invite.
     * @param username The username of the player that sent the invite.
     */

    public accept(player: Player, username = ''): void {
        let invite = this.takeInvite(player, username);

        if (!invite) return player.notify('这个组队邀请已经过期了。');

        if (player.party) return player.notify('你已经在队伍里了。');

        // Everyone has left the party in the meantime.
        if (invite.party.members.length === 0) return player.notify('这支队伍已经解散了。');

        if (invite.party.isFull()) return player.notify('这支队伍已经满了。');

        invite.party.add(player);
    }

    /**
     * Declines the invite of another player and lets them know.
     * @param player The player that is declining the invite.
     * @param username The username of the player that sent the invite.
     */

    public decline(player: Player, username = ''): void {
        this.takeInvite(player, username)?.inviter.notify(
            `${Utils.formatName(player.username)} 拒绝了组队邀请。`
        );
    }

    /**
     * Removes a player from their party, either because they want to or as they're logging out.
     * @param player The player that is leaving their party.
     */

    public leave(player: Player): void {
        player.party?.remove(player);
    }

    /**
     * Removes another player from the party.
     * @param player The leader of the party.
     * @param username The username of the member that is being removed.
     */

    public kick(player: Player, username = ''): void {
        let member = this.getMember(player, username);

        if (!member) return;

        player.party!.remove(member, true);

        member.notify('你被请出了队伍。');
    }

    /**
     * Makes another member the leader of the party.
     * @param player The leader of the party.
     * @param username The username of the member that is taking over.
     */

    public promote(player: Player, username = ''): void {
        let member = this.getMember(player, username);

        if (member) player.party!.promote(member);
    }

    /**
     * Changes how the party shares experience and drops.
     * @param player The leader of the party.
     * @param sharedExperience Whether the experience of a hit is split between the members.
     * @param lootMode Determines who receives the drops.
     */

    public setRules(
        player: Player,
        sharedExperience = player.party?.sharedExperience,
        lootMode = player.party?.lootMode
    ): void {
        if (!this.isLeader(player)) return;

        if (player.party!.setRules(!!sharedExperience, lootMode!)) return;

        player.notify('规则改得太快了，等两秒再改。');

        // The client may already be displaying the new rules.
        player.party!.update();
    }

    /**
     * Starts a ready check for all the members of the party.
     * @param player The leader of the party.
     */

    public startReadyCheck(player: Player): void {
        if (this.isLeader(player)) player.party!.startReadyCheck();
    }

    /**
     * Handles a message in the chat of the party.
     * @param player The player that is sending the message.
     * @param message The contents of the message, it has to be sanitized already.
     */

    public chat(player: Player, message: string): void {
        if (!message) return;

        if (!player.party) return player.notify('你还没有加入队伍。');

        if (player.isMuted()) return player.notify('misc:MUTED', 'crimson');

        player.party.chat(player, Filter.clean(message));
    }

    /**
     * Makes sure that a player is allowed to manage the party that they're in.
     * @param player The player that we are checking.
     * @returns Whether the player is the leader of a party.
     */

    private isLeader(player: Player): boolean {
        if (player.party?.leader === player) return true;

        player.notify(player.party ? '只有队长可以这么做。' : '你还没有加入队伍。');

        return false;
    }

    /**
     * Finds the member of a party that the leader wants to do something with.
     * @param player The leader of the party.
     * @param username The username of the member.
     * @returns The member, or undefined if the player isn't allowed to manage them.
     */

    private getMember(player: Player, username: string): Player | undefined {
        if (!this.isLeader(player)) return undefined;

        let member = player.party!.getMember(username);

        return member === player ? undefined : member;
    }

    /**
     * @param player The player whose invites we want.
     * @returns All the invites that the player has received.
     */

    private getInvites(player: Player): Map<string, Invite> {
        let invites = this.invites.get(player);

        if (!invites) this.invites.set(player, (invites = new Map()));

        return invites;
    }

    /**
     * Grabs an invite in order to respond to it, which can only be done once.
     * @param player The player that received the invite.
     * @param username The username of the player that sent it.
     * @returns The invite if there is one and if it hasn't expired yet.
     */

    private takeInvite(player: Player, username: string): Invite | undefined {
        let invite = this.getInvites(player).get(username.toLowerCase());

        if (!invite || invite.answered) return undefined;

        // The invite itself stays, it still prevents the player from being invited too often.
        invite.answered = true;

        if (Date.now() - invite.timestamp > Modules.Constants.PARTY_INVITE_DURATION)
            return undefined;

        return invite;
    }
}
