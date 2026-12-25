import Utils from '@kaetram/common/util/utils';
import { Modules } from '@kaetram/common/network';

import type World from '../game/world';

/**
 * Events are special events that occur during the weekends. These may include 1.5x experience,
 * double the drop rates, amongst other things.
 */

export default class Events {
    public activeEvent = '';

    private events = ['double drops', '1.5x experience', 'lumberjacking', 'mining'];

    // Names of the events as displayed to the player.
    private names: { [event: string]: string } = {
        'double drops': '双倍掉落',
        '1.5x experience': '1.5 倍经验',
        lumberjacking: '双倍伐木',
        mining: '双倍采矿'
    };

    // Store constants of the altered values.
    public doubleDropProbability = Modules.Constants.DROP_PROBABILITY / 2;
    public experiencePerHit = Modules.Constants.EXPERIENCE_PER_HIT * 1.5;

    public constructor(private world: World) {
        this.check();

        // Check the activity of the event every hour.
        setInterval(this.check.bind(this), Modules.Constants.EVENTS_CHECK_INTERVAL);
    }

    /**
     * Checks whether or not whether the current day of the week is a weekend.
     * If it is, and if an event is not active, then we will activate it and signal
     * to all the players that it is active.
     */

    private check(): void {
        let isWeekend = new Date().getDay() % 6 === 0;

        // Skip if it is weekend.
        if (!isWeekend) return this.disable();

        // An event is active so we stop here.
        if (this.activeEvent) return;

        // Pick an event based on the remainder of the week number.
        this.activeEvent = this.events[this.getWeekNumber() % this.events.length];

        // Broadcast the event to all the players.
        this.world.globalMessage('WORLD', `${this.getName()}活动开始了！`);

        // Enable the double harvesting.
        if (this.activeEvent === 'lumberjacking') Utils.doubleLumberjacking = true;
        if (this.activeEvent === 'mining') Utils.doubleMining = true;
    }

    /**
     * Disables all the events.
     */

    private disable(): void {
        if (this.activeEvent) this.world.globalMessage('WORLD', `${this.getName()}活动结束了。`);

        this.activeEvent = '';

        // Disable the double harvesting.
        Utils.doubleLumberjacking = false;
        Utils.doubleMining = false;
    }

    /**
     * @returns The name of the currently active event that we display to the player.
     */

    public getName(): string {
        return this.names[this.activeEvent] || this.activeEvent;
    }

    /**
     * Grabs the current week number, we use this to determine which
     * event to activate based on a remainder of the week number.
     * @returns The week number.
     */

    private getWeekNumber(): number {
        let current = new Date(),
            yearStart = new Date(current.getFullYear(), 0, 1),
            days = Math.floor((current.getTime() - yearStart.getTime()) / 86_400_000);

        return Math.ceil((current.getDay() + days + 1) / 7);
    }

    /**
     * @returns Whether or not the currently active event is double experience.
     */

    public isDoubleDrop(): boolean {
        return this.activeEvent === 'double drops';
    }

    /**
     * @returns Whether or not the currently active event is double experience.
     */

    public isIncreasedExperience(): boolean {
        return this.activeEvent === '1.5x experience';
    }
}
