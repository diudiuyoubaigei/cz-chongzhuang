import Menu from './menu';

import Util from '../utils/util';

import { Modules, Opcodes, Packets } from '@kaetram/common/network';

import type Game from '../game';
import type { DailyPacketData, DailyReward } from '@kaetram/common/network/impl/daily';

/**
 * The questboard, it displays the daily quest and what the player gets for finishing it.
 */

export default class Daily extends Menu {
    public override identifier: number = Modules.Interfaces.Daily;

    private tier: HTMLElement = document.querySelector('#daily-tier')!;
    private objective: HTMLElement = document.querySelector('#daily-objective')!;
    private progress: HTMLElement = document.querySelector('#daily-progress')!;
    private bar: HTMLElement = document.querySelector('#daily-bar > div')!;
    private received: HTMLElement = document.querySelector('#daily-received')!;
    private rewards: HTMLUListElement = document.querySelector('#daily-rewards')!;
    private notify: HTMLInputElement = document.querySelector('#daily-notify')!;
    private claim: HTMLButtonElement = document.querySelector('#daily-claim')!;

    public constructor(private game: Game) {
        super('#daily', '#close-daily');

        this.claim.addEventListener('click', () =>
            this.game.socket.send(Packets.Daily, { opcode: Opcodes.Daily.Claim })
        );

        this.notify.addEventListener('change', () =>
            this.game.socket.send(Packets.Daily, {
                opcode: Opcodes.Daily.Notify,
                notify: this.notify.checked
            })
        );
    }

    /**
     * Displays the task that the server has sent us, and what we have
     * received for the previous one if we have just claimed the reward.
     * @param info Contains the task and its rewards.
     */

    public handle(info: DailyPacketData): void {
        let { tier, mob, level, count, progress, notify, rewards, received } = info;

        this.tier.textContent = `每日任务 · ${tier}`;
        this.objective.textContent = `击败 ${count} 个${mob}（${level} 级）`;
        this.progress.textContent = `${progress} / ${count}`;
        this.bar.style.width = `${(progress / count) * 100}%`;

        this.notify.checked = notify;
        this.claim.disabled = progress < count;

        this.received.hidden = !received;
        this.received.textContent = received
            ? `已存进银行：${received.map(({ name, count }) => `${name} ×${count}`).join('、')}`
            : '';

        this.rewards.innerHTML = '';

        for (let reward of rewards) this.rewards.append(this.createReward(reward));

        // Claiming updates the menu, there's no need to open it again.
        if (!this.isVisible()) this.show();
    }

    /**
     * Creates an element for the list of rewards.
     * @param reward Contains the item, the amount, and how likely it is.
     * @returns A list element.
     */

    private createReward({ key, name, count, chance }: DailyReward): HTMLElement {
        let element = document.createElement('li'),
            image = document.createElement('div'),
            title = document.createElement('p'),
            odds = document.createElement('p');

        element.classList.add('slice-list-item');

        image.classList.add('daily-reward-image');
        image.style.backgroundImage = Util.getImageURL(key);

        title.classList.add('daily-reward-name');
        title.textContent = `${name} ${count[0]}-${count[1]}`;

        odds.textContent = chance === 100 ? '必得' : `${chance}%`;

        element.append(image, title, odds);

        return element;
    }
}
