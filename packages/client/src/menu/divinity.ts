import Menu from './menu';

import { Divinities } from '@kaetram/common/util/divinities';
import { Modules, Opcodes, Packets } from '@kaetram/common/network';

import type Game from '../game';
import type { DivinityInfo } from '@kaetram/common/util/divinities';

/**
 * The list of divinity abilities, clicking on one of them switches it on or off.
 */

export default class Divinity extends Menu {
    public override identifier: number = Modules.Interfaces.Divinity;

    private level: HTMLElement = document.querySelector('#divinity-level')!;
    private list: HTMLUListElement = document.querySelector('#divinity-list')!;

    private elements: { [key: string]: HTMLElement } = {};

    public constructor(private game: Game) {
        super('#abilities-divinity', '#close-divinity', '#divinity');

        for (let key in Divinities) {
            this.elements[key] = this.createElement(key, Divinities[key]);

            this.list.append(this.elements[key]);
        }
    }

    /**
     * Updates the list prior to displaying it, the player may have gained a level.
     */

    public override show(): void {
        this.synchronize();

        super.show();
    }

    /**
     * Highlights the active ability and greys out those that the player doesn't have the level for.
     */

    public override synchronize(): void {
        let { divinity, skills } = this.game.player,
            level = skills[Modules.Skills.Divinity]?.level || 1;

        this.level.textContent = `等级 ${level} · 点数 ${divinity.points}/${divinity.maxPoints}`;

        for (let key in this.elements) {
            this.elements[key].classList.toggle('active', key === divinity.active);
            this.elements[key].classList.toggle('locked', level < Divinities[key].level);
        }
    }

    /**
     * Creates the element for an ability.
     * @param key The key of the ability, which is what the server receives.
     * @param info Contains the name, the description, and what's required to use it.
     * @returns A list element.
     */

    private createElement(
        key: string,
        { name, description, icon, level, drain }: DivinityInfo
    ): HTMLElement {
        let element = document.createElement('li'),
            image = document.createElement('div'),
            text = document.createElement('div'),
            title = document.createElement('p'),
            details = document.createElement('small');

        element.classList.add('slice-list-item');

        image.classList.add('divinity-image');
        image.style.backgroundImage = `url('/img/interface/skills/${Modules.Skills[
            icon
        ].toLowerCase()}.png')`;

        text.classList.add('divinity-text-container');
        title.textContent = `${name}（${level} 级，每次扣 ${drain} 点）`;
        details.textContent = description;

        text.append(title, details);
        element.append(image, text);

        element.addEventListener('click', () =>
            this.game.socket.send(Packets.Divinity, { opcode: Opcodes.Divinity.Toggle, key })
        );

        return element;
    }
}
