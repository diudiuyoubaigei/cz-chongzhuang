import Menu from './menu';

import Util from '../utils/util';

import { Modules, Opcodes, Packets } from '@kaetram/common/network';

import type Game from '../game';
import type { DivinityOffering } from '@kaetram/common/network/impl/divinity';

/**
 * The menu of an altar, players offer the souls in their inventory for divinity experience.
 */

export default class Altar extends Menu {
    public override identifier: number = Modules.Interfaces.Altar;

    private total: HTMLElement = document.querySelector('#altar-total')!;
    private offerButton: HTMLButtonElement = document.querySelector('#altar-offer')!;
    private list: HTMLUListElement = document.querySelector('#altar-list')!;

    public constructor(private game: Game) {
        super('#altar', '#close-altar');

        this.offerButton.addEventListener('click', () => this.offer());
    }

    /**
     * Displays everything that can be offered, the server sends us
     * a new list whenever we have offered something.
     * @param offerings The items and how much experience they're worth.
     */

    public handle(offerings: DivinityOffering[]): void {
        let total = offerings.reduce((sum, { experience }) => sum + experience, 0);

        this.total.textContent = total
            ? `背包里的加起来值 ${total} 点经验。`
            : '背包里没有能献上的东西，去打怪收集灵魂吧。';

        this.offerButton.disabled = !total;

        this.list.innerHTML = '';

        for (let offering of offerings) this.list.append(this.createElement(offering));

        // Offering something updates the menu, there's no need to open it again.
        if (!this.isVisible()) this.show();
    }

    /**
     * Creates the element for an item, clicking on it offers the entire stack.
     * @param offering Contains the slot of the item and what it's worth.
     * @returns A list element.
     */

    private createElement({ index, key, name, count, experience }: DivinityOffering): HTMLElement {
        let element = document.createElement('li'),
            image = document.createElement('div'),
            title = document.createElement('p'),
            value = document.createElement('p');

        element.classList.add('slice-list-item');

        image.classList.add('divinity-image');
        image.style.backgroundImage = Util.getImageURL(key);

        title.classList.add('divinity-text-container');
        title.textContent = `${name} ×${count}`;

        value.textContent = `+${experience}`;

        element.append(image, title, value);

        element.addEventListener('click', () => this.offer(index));

        return element;
    }

    /**
     * @param index The slot to offer, everything if there is none.
     */

    private offer(index?: number): void {
        this.game.socket.send(Packets.Divinity, { opcode: Opcodes.Divinity.Offer, index });
    }
}
