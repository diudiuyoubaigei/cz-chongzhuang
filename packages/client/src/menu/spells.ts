import Menu from './menu';

import { Spells as SpellList } from '@kaetram/common/util/spells';
import { Modules, Packets } from '@kaetram/common/network';

import type Game from '../game';
import type { SpellInfo } from '@kaetram/common/util/spells';

/**
 * The spellbook, clicking on a spell adds it to the attacks with a magic weapon.
 */

export default class Spells extends Menu {
    public override identifier: number = Modules.Interfaces.Spells;

    private level: HTMLElement = document.querySelector('#spells-level')!;
    private list: HTMLUListElement = document.querySelector('#spells-list')!;

    private elements: { [key: string]: HTMLElement } = {};

    public constructor(private game: Game) {
        super('#spells', '#close-spells', '#mana');

        for (let key in SpellList) {
            this.elements[key] = this.createElement(key, SpellList[key]);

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
     * Highlights the spell in use and greys out those that the player doesn't have the level for.
     */

    public override synchronize(): void {
        let { spell, skills } = this.game.player,
            level = skills[Modules.Skills.Magic]?.level || 1;

        this.level.textContent = spell
            ? `魔法 ${level} 级 · 正在用${SpellList[spell].name}`
            : `魔法 ${level} 级 · 还没选法术`;

        for (let key in this.elements) {
            this.elements[key].classList.toggle('active', key === spell);
            this.elements[key].classList.toggle('locked', level < SpellList[key].level);
        }
    }

    /**
     * Creates the element for a spell.
     * @param key The key of the spell, which is what the server receives.
     * @param info Contains the name, what the spell does, and what's required to use it.
     * @returns A list element.
     */

    private createElement(
        key: string,
        { name, level, damage, mana, cooldown }: SpellInfo
    ): HTMLElement {
        let element = document.createElement('li'),
            image = document.createElement('div'),
            text = document.createElement('div'),
            title = document.createElement('p'),
            details = document.createElement('small');

        element.classList.add('slice-list-item');

        image.classList.add('divinity-image');
        image.style.backgroundImage = `url('/img/interface/spells/${key}.png')`;

        text.classList.add('divinity-text-container');
        title.textContent = `${name}（${level} 级）`;
        details.textContent = `最高伤害 +${damage} · ${mana} 法力 · 每 ${cooldown / 1000} 秒一次`;

        text.append(title, details);
        element.append(image, text);

        element.addEventListener('click', () => this.game.socket.send(Packets.Spell, { key }));

        return element;
    }
}
