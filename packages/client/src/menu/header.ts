import { Spells } from '@kaetram/common/util/spells';
import { Divinities } from '@kaetram/common/util/divinities';

import type Player from '../entity/character/player/player';

/**
 * The header is the GUI on top of the screen that displays
 * the user's hitPoints, and exp bar. Every time there's
 * an update to the game's player, it gets relayed here.
 */

export default class Header {
    // Containers used for dimension calculations.
    private health: HTMLElement = document.querySelector('#health')!; // The health bar container element
    private mana: HTMLElement = document.querySelector('#mana')!; // Clicking the mana bar opens the spellbook.
    private stamina: HTMLElement = document.querySelector('#stamina')!; // The stamina bar, clicking it toggles running.
    private divinity: HTMLElement = document.querySelector('#divinity')!; // Clicking the divinity bar opens the abilities.

    // Masks used to display remaining hit points and mana.
    private healthMask: HTMLElement = document.querySelector('#health-mask')!; // The red element within the health bar.
    private manaMask: HTMLElement = document.querySelector('#mana-mask')!;
    private staminaMask: HTMLElement = document.querySelector('#stamina-mask')!;
    private divinityMask: HTMLElement = document.querySelector('#divinity-mask')!;

    // Text properties for the health and mana bars.
    private healthText: HTMLElement = this.health.querySelector('.health-text')!; // Numerical value of the health bar.
    private manaText: HTMLElement = this.mana.querySelector('.mana-text')!;
    private staminaText: HTMLElement = this.stamina.querySelector('.stamina-text')!;
    private divinityText: HTMLElement = this.divinity.querySelector('.divinity-text')!;

    public constructor(private player: Player) {
        this.player.onHitPoints(this.handleHitPoints.bind(this));
        this.player.onMana(this.handleMana.bind(this));
        this.player.onPoison(this.handlePoison.bind(this));
        this.player.onStamina(this.handleStamina.bind(this));
        this.player.onDivinity(this.handleDivinity.bind(this));
        this.player.onSpell(this.handleSpell.bind(this));

        this.handleSpell();
    }

    /**
     * Updates the health bar on the game screen.
     * @param hitPoints Current hit points of the player.
     * @param maxHitPoints Maximum attainable hit points (used to calcualte percentages).
     * @param decrease Whether or not the hit points are decreasing.
     */

    private handleHitPoints(hitPoints: number, maxHitPoints: number, decrease?: boolean): void {
        this.setPoints(
            this.health,
            this.healthMask,
            this.healthText,
            hitPoints,
            maxHitPoints,
            decrease
        );
    }

    /**
     * Updates the mana bar on the game screen.
     * @param mana Current mana of the player.
     * @param maxMana Maximum attainable mana (used to calcualte percentages).
     */

    public handleMana(mana: number, maxMana: number): void {
        this.setPoints(this.mana, this.manaMask, this.manaText, mana, maxMana);
    }

    /**
     * Updates the stamina bar on the game screen, it's highlighted while the player is running.
     */

    public handleStamina(): void {
        let { stamina, maxStamina, running } = this.player;

        this.setPoints(this.stamina, this.staminaMask, this.staminaText, stamina, maxStamina);

        this.stamina.classList.toggle('running', running);
        this.stamina.title = running ? '正在跑步，点一下改成走路' : '点一下开始跑步（Shift）';
    }

    /**
     * Highlights the mana bar while a spell goes along with the player's attacks.
     */

    private handleSpell(): void {
        let { spell } = this.player;

        this.mana.classList.toggle('active', !!spell);
        this.mana.title = spell
            ? `正在用${Spells[spell].name}，点一下打开法术书（B）`
            : '法力，点一下打开法术书（B）';
    }

    /**
     * Updates the divinity bar on the game screen, it's highlighted while an ability is active.
     */

    public handleDivinity(): void {
        let { points, maxPoints, active } = this.player.divinity;

        this.setPoints(this.divinity, this.divinityMask, this.divinityText, points, maxPoints);

        this.divinity.classList.toggle('active', !!active);
        this.divinity.title = active
            ? `正在使用${Divinities[active].name}，点一下看所有增益（V）`
            : '神性点数，点一下看所有增益（V）';
    }

    /**
     * Callback for when the player clicks on the stamina bar.
     * @param callback Toggles between walking and running.
     */

    public onRun(callback: () => void): void {
        this.stamina.addEventListener('click', callback);
    }

    /**
     * Updates the poison status by changing the colour of the health bar.
     * @param status The current status of the player's poison.
     */

    public handlePoison(status: boolean): void {
        if (status) this.healthMask.classList.add('health-mask-poison');
        else this.healthMask.classList.remove('health-mask-poison');
    }

    /**
     * Updates the width of all the bars when the window is resized.
     */

    public resize(): void {
        this.handleHitPoints(this.player.hitPoints, this.player.maxHitPoints);
        this.handleMana(this.player.mana, this.player.maxMana);
        this.handleStamina();
        this.handleDivinity();
    }

    /**
     * Responsible for updating the width of the mask element to represent
     * the percentage of points remaining. The mask element uses the width
     * of the container element (since they're the same original width) to
     * calculate the percentage of points remaining.
     * @param element The element we are updating the width of.
     * @param maskElement Used to compare against the element's width.
     * @param textElement The text element we are adding the points info to.
     * @param points The points value we are updating the element with.
     * @param maxPoints The maximum points value.
     * @param decrease Whether or not the points value is decreasing.
     */

    private setPoints(
        element: HTMLElement,
        maskElement: HTMLElement,
        textElement: HTMLElement,
        points: number,
        maxPoints: number,
        decrease?: boolean
    ): void {
        let percentage = points / maxPoints;

        maskElement.style.width = `${Math.floor(element.offsetWidth * percentage).toString()}px`;

        textElement.textContent = `${points}/${maxPoints}`;

        if (decrease) this.flash();
    }

    /**
     * Temporarily replaces the mask of the health bar with the white version
     * and then quickly changes it back. This gives the illusion of the health
     * bar flashing white.
     */

    private flash(): void {
        this.healthMask.classList.add('health-mask-white');

        window.setTimeout(() => this.healthMask.classList.remove('health-mask-white'), 150);
    }
}
