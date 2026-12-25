import Item from '../../objects/item';
import data from '../../../../../data/dailies.json';
import mobData from '../../../../../data/mobs.json';

import Utils from '@kaetram/common/util/utils';
import { Modules, Opcodes } from '@kaetram/common/network';
import { DailyPacket } from '@kaetram/common/network/impl';

import type Player from './player';
import type { DailyPacketData, DailyReward } from '@kaetram/common/network/impl/daily';

export type Tier = keyof typeof data.tiers;

let mobs = mobData as { [key: string]: { name: string; level?: number } };

interface TierData {
    name: string;
    mobs: string[];
    count: number[];
    rewards: { key: string; count: number[]; chance: number }[];
}

export interface SerializedDaily {
    tier: Tier;
    mob: string;
    count: number;
    progress: number;
    day: number; // The day on which the task was given to the player.
    notify: boolean;
}

/**
 * The daily quest of a player. A questboard gives them a random task to defeat a number of
 * monsters according to their level. Afterwards they return to a questboard for the reward,
 * which is when they receive the next task.
 */

export default class Daily {
    private task?: SerializedDaily;

    public constructor(private player: Player) {}

    /**
     * Loads the task from the database.
     * @param task The task that was saved, there's none if the player has never used a questboard.
     */

    public load(task?: SerializedDaily): void {
        // The task may no longer exist if we have changed the data in the meantime.
        if (!task || !(task.tier in data.tiers) || !(task.mob in mobs)) return;

        this.task = task;
    }

    /**
     * Displays the current task to the player.
     */

    public open(): void {
        // A task that the player hasn't started yet is replaced once a new day begins.
        if (!this.task || (this.task.progress === 0 && this.task.day !== this.getDay()))
            this.task = this.create();

        this.send(Opcodes.Daily.Open);
    }

    /**
     * Called whenever the player kills a mob.
     * @param key The key of the mob that was killed.
     */

    public kill(key: string): void {
        if (!this.task || this.isFinished() || this.task.mob !== key) return;

        this.task.progress++;

        if (!this.isFinished() || !this.task.notify) return;

        this.player.popup('每日任务完成！', '回银行的任务板领取奖励吧。', '#33cc33', 'achievement');
    }

    /**
     * Puts the rewards into the bank of the player and gives them the next task. The first
     * reward is guaranteed, it's a matter of luck for the others.
     */

    public claim(): void {
        if (!this.task || !this.isFinished()) return;

        let { rewards } = this.getTier(this.task.tier);

        let useBank = this.player.canUseBank(),
            container = useBank ? this.player.bank : this.player.inventory;

        // Without a bank there's no room for resources, they'd need a slot for every single piece.
        if (!useBank) rewards = rewards.filter(({ key }) => new Item(key, -1, -1).stackable);

        // Every reward may need a slot of its own, resources don't take up more since the bank stacks them.
        if (container.getEmptySlots() < rewards.length)
            return this.player.notify(
                `${useBank ? '银行' : '背包'}里至少要留 ${rewards.length} 个空位才能领奖。`
            );

        let received = [];

        for (let { key, count, chance } of rewards) {
            if (Utils.randomInt(1, 100) > chance) continue;

            let item = new Item(key, -1, -1, false, Utils.randomInt(count[0], count[1]));

            container.add(item);

            received.push({ name: item.name, count: item.count });
        }

        this.task = this.create();

        this.send(Opcodes.Daily.Claim, received);
    }

    /**
     * Changes whether or not the player is told about having finished the task.
     * @param notify The new state.
     */

    public setNotify(notify: boolean): void {
        if (this.task) this.task.notify = notify;
    }

    /**
     * Picks a random task that is suitable for the level of the player.
     * @returns A task that hasn't been started yet.
     */

    private create(): SerializedDaily {
        let { level } = this.player,
            tier = this.pickTier(level),
            { mobs: keys, count } = this.getTier(tier),
            // Nobody has to fight against monsters that are out of their league.
            candidates = keys.filter((key) => this.getMobLevel(key) <= level + 5);

        // Avoid giving out the same task twice in a row.
        if (candidates.length > 1) candidates = candidates.filter((key) => key !== this.task?.mob);

        return {
            tier,
            mob: candidates[Utils.randomInt(0, candidates.length - 1)],
            count: Utils.randomInt(count[0], count[1]),
            progress: 0,
            day: this.getDay(),
            notify: this.task?.notify ?? true
        };
    }

    /**
     * Determines how difficult the task is going to be.
     * @param level The combat level of the player.
     * @returns The key of the tier, it's up to luck for players past level 150.
     */

    private pickTier(level: number): Tier {
        if (level < 50) return 'beginner';
        if (level < 100) return 'intermediate';
        if (level < 150) return 'advanced';

        let roll = Utils.randomInt(1, 100);

        if (level < 200) return roll <= 50 ? 'advanced' : 'elite';

        return roll <= 25 ? 'advanced' : roll <= 90 ? 'elite' : 'master';
    }

    /**
     * Sends the current task to the client.
     * @param opcode Whether we are opening the questboard or have just claimed the reward.
     * @param received The rewards that the player got.
     */

    private send(opcode: Opcodes.Daily, received?: DailyPacketData['received']): void {
        let { tier, mob, count, progress, notify } = this.task!,
            { name, rewards } = this.getTier(tier);

        this.player.send(
            new DailyPacket(opcode, {
                tier: name,
                mob: mobs[mob].name,
                level: this.getMobLevel(mob),
                count,
                progress,
                notify,
                rewards: rewards.map(
                    (reward) =>
                        ({ ...reward, name: new Item(reward.key, -1, -1).name }) as DailyReward
                ),
                received
            })
        );
    }

    /**
     * @returns Whether the player has killed enough mobs.
     */

    private isFinished(): boolean {
        return !!this.task && this.task.progress >= this.task.count;
    }

    private getTier(tier: Tier): TierData {
        return data.tiers[tier];
    }

    private getMobLevel(key: string): number {
        return mobs[key].level || 1;
    }

    /**
     * @returns The number of the current day, it changes at midnight of the game's time zone.
     */

    private getDay(): number {
        return Math.floor((Date.now() + Modules.Constants.DAY_OFFSET) / 86_400_000);
    }

    public serialize(): SerializedDaily | undefined {
        return this.task;
    }
}
