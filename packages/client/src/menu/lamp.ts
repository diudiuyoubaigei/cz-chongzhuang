import Menu from './menu';

import { Modules, Packets } from '@kaetram/common/network';

import type Game from '../game';

/**
 * The list of skills that shows up when the player uses an experience lamp.
 */

export default class Lamp extends Menu {
    public override identifier: number = Modules.Interfaces.Lamp;

    private list: HTMLUListElement = document.querySelector('#lamp-list')!;

    public constructor(private game: Game) {
        super('#lamp', '#close-lamp');
    }

    /**
     * Displays the skills and what the lamp is worth for each of them.
     * @param experience The experience that the lamp gives for every level.
     */

    public open(experience: number): void {
        this.list.innerHTML = '';

        for (let skill of Modules.SkillsOrder)
            this.list.append(this.createElement(skill, experience));

        this.show();
    }

    /**
     * Creates the element for a skill, clicking on it uses up the lamp.
     * @param skill The skill that the player may pick.
     * @param experience The experience that the lamp gives for every level.
     * @returns A list element.
     */

    private createElement(skill: Modules.Skills, experience: number): HTMLElement {
        let element = document.createElement('li'),
            image = document.createElement('div'),
            title = document.createElement('p'),
            value = document.createElement('p'),
            level = this.game.player.skills[skill]?.level || 1;

        element.classList.add('slice-list-item');

        image.classList.add('divinity-image');
        image.style.backgroundImage = `url('/img/interface/skills/${Modules.Skills[
            skill
        ].toLowerCase()}.png')`;

        title.classList.add('divinity-text-container');
        title.textContent = `${Modules.SkillNames[skill]}（${level} 级）`;

        value.textContent = `+${experience * level}`;

        element.append(image, title, value);

        element.addEventListener('click', () => {
            this.game.socket.send(Packets.Lamp, { experience, skill });
            this.hide();
        });

        return element;
    }
}
