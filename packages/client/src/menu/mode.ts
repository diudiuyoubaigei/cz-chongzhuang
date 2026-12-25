import Util from '../utils/util';

import { Modules, Packets } from '@kaetram/common/network';

import type Game from '../game';

/**
 * The choice between the regular game and the different kinds of ironman. Unlike other menus it
 * stays on the screen until the player has made up their mind, since that's permanent.
 */

export default class Mode {
    private container: HTMLElement = document.querySelector('#mode')!;
    private hardcore: HTMLInputElement = document.querySelector('#mode-hardcore')!;
    private confirm: HTMLButtonElement = document.querySelector('#mode-confirm')!;

    public constructor(private game: Game) {
        this.container.addEventListener('change', () => this.update());
        this.confirm.addEventListener('click', () => this.choose());
    }

    /**
     * Displays the question, called when the server asks for the game mode.
     */

    public show(): void {
        this.update();

        Util.fadeIn(this.container);
    }

    /**
     * Removes the question, which is once the server has accepted the choice.
     */

    public hide(): void {
        if (this.container.style.display === 'flex') Util.fadeOut(this.container);
    }

    /**
     * Hardcore is an addition to ironman, there's no such thing for the regular game. We also put the
     * name of the mode on the button such that the player knows what they're about to become.
     */

    private update(): void {
        let selected = this.getSelected(),
            isRegular = selected.value === '0';

        this.hardcore.disabled = isRegular;

        if (isRegular) this.hardcore.checked = false;

        this.confirm.textContent = `就选${this.hardcore.checked ? '硬核' : ''}${
            selected.dataset.name
        }`;
    }

    /**
     * Sends the choice to the server.
     */

    private choose(): void {
        let mode = parseInt(this.getSelected().value);

        if (this.hardcore.checked) mode |= Modules.GameModes.Hardcore;

        this.game.socket.send(Packets.Mode, { mode });
    }

    private getSelected(): HTMLInputElement {
        return this.container.querySelector('input[name="mode"]:checked')!;
    }
}
