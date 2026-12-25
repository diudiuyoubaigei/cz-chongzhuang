import Menu from './menu';

import Util from '../utils/util';

import AutoLootRules, { MAX_RULES } from '@kaetram/common/util/autoloot';
import { Modules, Opcodes, Packets } from '@kaetram/common/network';

import type Game from '../game';
import type { LootRule } from '@kaetram/common/util/autoloot';
import type { AutoLootPacketData, LootRecord } from '@kaetram/common/network/impl/autoloot';

type Field = HTMLInputElement | HTMLSelectElement;

/**
 * Lets the player decide which of the drops go straight into their inventory.
 */

export default class AutoLoot extends Menu {
    public override identifier: number = Modules.Interfaces.AutoLoot;

    private enabled: HTMLInputElement = document.querySelector('#autoloot-enabled')!;
    private quests: HTMLInputElement = document.querySelector('#autoloot-quests')!;
    private rest: HTMLSelectElement = document.querySelector('#autoloot-rest')!;
    private list: HTMLUListElement = document.querySelector('#autoloot-rules')!;
    private addButton: HTMLButtonElement = document.querySelector('#autoloot-add')!;
    private form: HTMLFormElement = document.querySelector('#autoloot-form')!;
    private history: HTMLUListElement = document.querySelector('#autoloot-history')!;

    // The conditions, their names are those of the properties of a rule.
    private fields: NodeListOf<Field> = this.form.querySelectorAll('[name]');

    private settings = AutoLootRules.getDefault();
    private selected = -1; // Index of the rule that is being edited.

    public constructor(private game: Game) {
        super('#autoloot', '#close-autoloot', '#autoloot-button');

        for (let field of [this.enabled, this.quests, this.rest])
            field.addEventListener('change', () => this.handleChange());

        this.form.addEventListener('change', () => this.handleRule());
        this.form.addEventListener('submit', (event) => event.preventDefault());

        this.addButton.addEventListener('click', () => this.addRule());

        this.addAction('up', () => this.move(-1));
        this.addAction('down', () => this.move(1));
        this.addAction('remove', () => {
            this.settings.rules.splice(this.selected, 1);
            this.selected = -1;
        });
    }

    /**
     * Asks for the settings and for what has happened so far whenever the menu is opened.
     */

    public override show(): void {
        super.show();

        this.game.socket.send(Packets.AutoLoot, { opcode: Opcodes.AutoLoot.List });
    }

    /**
     * Displays what we've received from the server.
     */

    public handle({ settings, history }: AutoLootPacketData): void {
        this.settings = settings;

        if (this.selected >= settings.rules.length) this.selected = -1;

        this.update();
        this.showHistory(history);
    }

    /**
     * Handles a button that does something with the rule that is being edited.
     * @param name What the button is for.
     * @param callback Changes the rules.
     */

    private addAction(name: string, callback: () => void): void {
        this.form.querySelector(`[data-action="${name}"]`)!.addEventListener('click', () => {
            callback();

            this.save();
        });
    }

    private addRule(): void {
        if (this.settings.rules.length >= MAX_RULES) return;

        this.selected = this.settings.rules.push({ loot: true }) - 1;

        this.save();
    }

    /**
     * Changes the place of the current rule, the ones at the top matter more.
     * @param offset How many places down.
     */

    private move(offset: number): void {
        let { rules } = this.settings,
            index = this.selected + offset;

        if (index < 0 || index >= rules.length) return;

        rules.splice(index, 0, ...rules.splice(this.selected, 1));

        this.selected = index;
    }

    private handleChange(): void {
        this.settings.enabled = this.enabled.checked;
        this.settings.quests = this.quests.checked;
        this.settings.loot = !!this.rest.value;

        this.save();
    }

    /**
     * Reads the conditions of the current rule from the form.
     */

    private handleRule(): void {
        if (this.selected < 0) return;

        this.settings.rules[this.selected] = Object.fromEntries(
            [...this.fields].map(({ name, value }) => [name, value])
        ) as unknown as LootRule;

        this.save();
    }

    /**
     * Sends the settings to the server, it checks them the same way that we do.
     */

    private save(): void {
        this.settings = AutoLootRules.sanitize(this.settings);

        this.game.socket.send(Packets.AutoLoot, {
            opcode: Opcodes.AutoLoot.Update,
            settings: this.settings
        });

        this.update();
    }

    private update(): void {
        let { enabled, quests, loot, rules } = this.settings;

        this.enabled.checked = enabled;
        this.quests.checked = quests;
        this.rest.value = loot ? '1' : '';

        this.list.innerHTML = '';

        for (let [index, rule] of rules.entries()) this.list.append(this.createRule(rule, index));

        this.addButton.disabled = rules.length >= MAX_RULES;
        this.addButton.textContent = `加一条规则（${rules.length}/${MAX_RULES}）`;

        let current = rules[this.selected];

        this.form.hidden = !current;

        if (!current) return;

        for (let field of this.fields) {
            let value = current[field.name as keyof LootRule];

            // The action is the only one that is always there.
            field.value = value === true ? '1' : `${value || ''}`;
        }
    }

    private createRule(rule: LootRule, index: number): HTMLLIElement {
        let element = document.createElement('li'),
            action = document.createElement('strong'),
            description = document.createElement('span');

        element.className = 'slice-list-item';
        element.classList.toggle('active', index === this.selected);
        element.classList.toggle('leave', !rule.loot);

        action.textContent = rule.loot ? '捡' : '不捡';
        description.textContent = AutoLootRules.describe(rule);

        element.append(action, description);

        element.addEventListener('click', () => {
            this.selected = index === this.selected ? -1 : index;

            this.update();
        });

        return element;
    }

    /**
     * Displays what happened to the drops since the player has logged in, the latest ones first.
     */

    private showHistory(history: LootRecord[]): void {
        this.history.innerHTML = '';

        if (history.length === 0) {
            let element = document.createElement('li');

            element.textContent = '还没有记录。';

            this.history.append(element);
        }

        for (let { key, name, looted, left } of history.reverse()) {
            let element = document.createElement('li'),
                image = document.createElement('div'),
                text = document.createElement('span'),
                counts = document.createElement('small');

            element.className = 'slice-list-item';

            image.className = 'autoloot-image';
            image.style.backgroundImage = Util.getImageURL(key);

            text.textContent = name;
            counts.textContent = [
                ...(looted ? [`捡了 ${looted.toLocaleString('zh-CN')}`] : []),
                ...(left ? [`留下 ${left.toLocaleString('zh-CN')}`] : [])
            ].join('，');

            element.append(image, text, counts);

            this.history.append(element);
        }
    }

    /**
     * Handles the keys pressed while one of the input fields is being used.
     * @param key The key that was pressed.
     */

    public keyDown(key: string): void {
        // The field is saved when it loses the focus.
        if (key === 'Escape' || key === 'Enter') (document.activeElement as HTMLElement).blur();
    }

    /**
     * @returns Whether the player is typing into one of the input fields.
     */

    public isInputActive(): boolean {
        return this.form.contains(document.activeElement);
    }
}
