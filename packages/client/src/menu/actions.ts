import Menu from './menu';

import Util from '../utils/util';

import { Modules } from '@kaetram/common/network';

import type { Bonuses, Enchantments, Stats } from '@kaetram/common/types/item';

export default class Actions extends Menu {
    private page: HTMLElement = document.querySelector('#action-page')!;

    // Contains the list of actions.
    private list: HTMLUListElement = document.querySelector('#action-page > ul')!;

    // Info about the current action.
    private name: HTMLElement = document.querySelector('#action-page > .action-item-name')!;
    private description: HTMLElement = document.querySelector(
        '#action-page > .action-item-description'
    )!;

    // Drop dialog elements
    public dropDialog: HTMLElement = document.querySelector('#action-drop')!;
    private dropCount: HTMLInputElement = document.querySelector('#action-drop .dialog-count')!;
    private dropAccept: HTMLElement = document.querySelector('#action-drop .dialog-accept')!;
    private dropCancel: HTMLElement = document.querySelector('#action-drop .dialog-cancel')!;

    // What the buttons do, displayed when the player points at one of them.
    private titles: { [action in Modules.MenuActions]?: string } = {
        [Modules.MenuActions.Equip]: '装备',
        [Modules.MenuActions.Wield]: '拿在手上',
        [Modules.MenuActions.Eat]: '食用',
        [Modules.MenuActions.Interact]: '使用',
        [Modules.MenuActions.DropOne]: '丢弃一个',
        [Modules.MenuActions.DropMany]: '丢弃多个'
    };

    private buttonCallback?: (menuAction: Modules.MenuActions) => void;
    private dropCallback?: (count: number) => void;

    public constructor() {
        super('#action-container');

        this.dropCancel.addEventListener('click', this.hideDropDialog.bind(this));
        this.dropAccept.addEventListener('click', this.handleDrop.bind(this));
    }

    /**
     * Handles the click event for the drop dialog.
     */

    public handleDrop(): void {
        let count = this.dropCount.valueAsNumber;

        // Reset the input field value
        this.dropCount.value = '';

        // Hide the drop dialog.
        this.hideDropDialog();

        // Exit the actions menu dialog
        this.hide();

        // Send the callback to the inventory handler.
        this.dropCallback?.(count);
    }

    /**
     * Opens the action menu with a specified array of actions. We first clear
     * all the previous actions and load the new ones in.
     * @param actions Array of actions to append to our list prior to displaying.
     * @param name The name of the item that the actions are being performed on.
     * @param attackStats The attack stats of the item.
     * @param defenseStats The defense stats of the item.
     * @param bonuses The bonuses of the item.
     */

    public override show(
        actions: Modules.MenuActions[],
        name: string,
        attackStats: Stats,
        defenseStats: Stats,
        bonuses: Bonuses,
        enchantments: Enchantments,
        itemDescription = ''
    ): void {
        this.clear();

        for (let action of actions) this.add(action);

        // Update the name of the selected item.
        this.name.innerHTML = name;

        // Determine whether the description is for objects or items.
        if (itemDescription) this.description.innerHTML = itemDescription;
        else {
            // Clear the description.
            this.description.innerHTML = '';

            let attack = document.createElement('div'),
                defense = document.createElement('div'),
                bonusesDiv = document.createElement('div'),
                enchantmentsDiv = document.createElement('div');

            // Set the id's of the divs.
            attack.id = 'action-description-attack';
            defense.id = 'action-description-defense';
            bonusesDiv.id = 'action-description-bonuses';
            enchantmentsDiv.id = 'action-description-enchantments';

            // Apply the attack stats to the attack div.
            attack.innerHTML = `<u>攻击属性</u>
                钝击 ${attackStats.crush} <br>
                斩击 ${attackStats.slash} <br>
                刺击 ${attackStats.stab} <br>
                弓术 ${attackStats.archery} <br>
                魔法 ${attackStats.magic} <br>`;

            // Apply the defense stats to the defense div.
            defense.innerHTML = `<u>防御属性</u>
                钝击 ${defenseStats.crush} <br>
                斩击 ${defenseStats.slash} <br>
                刺击 ${defenseStats.stab} <br>
                弓术 ${defenseStats.archery} <br>
                魔法 ${defenseStats.magic} <br>`;

            // Apply the bonuses to the bonuses div.
            bonusesDiv.innerHTML = `<u>加成</u>
                精准 ${bonuses.accuracy} <br>
                力量 ${bonuses.strength} <br>
                弓术 ${bonuses.archery} <br>
                魔法 ${bonuses.magic} <br>`;

            // If the item has enchantments, apply them to the enchantments div.
            if (Object.keys(enchantments).length > 0) {
                // Apply the enchantments to the enchantments div.
                enchantmentsDiv.innerHTML = `<u>附魔</u>`;

                for (let key in enchantments) {
                    let enchantment =
                        Modules.EnchantmentNames[key as unknown as Modules.Enchantment];

                    enchantmentsDiv.innerHTML += `${enchantment} ${enchantments[key].level} 级<br>`;
                }
            }

            this.description.append(attack, defense, bonusesDiv, enchantmentsDiv);
        }

        super.show();
    }

    /**
     * Implementation of the `hide` superclass where we also hide the
     * drop dialog upon exiting the actions menu.
     */

    public override hide(): void {
        super.hide();

        // Hide the drop dialog.
        this.hideDropDialog();
    }

    /**
     * Appends an action element to the list of actions.
     * @param menuAction Enumeration containing the string text of the action.
     */

    public override add(menuAction: Modules.MenuActions): void {
        let element = document.querySelector<HTMLElement>(`.action-${menuAction}`);

        if (!element) {
            element = document.createElement('li');

            // Set the type of action to the button element
            element.classList.add('action-button', `action-${menuAction}`);
            element.title = this.titles[menuAction] || '';

            this.list.append(element);
        }

        // Assign an action when the element is clicked.
        element.addEventListener('click', (e) => {
            e.preventDefault();

            this.buttonCallback?.(menuAction);
        });
    }

    /**
     * Hides the description and shows the drop dialog. Also
     * focuses on the input field for the drop dialog.
     */

    public showDropDialog(): void {
        Util.fadeIn(this.dropDialog);

        this.page.classList.add('dimmed');

        this.dropCount.value = '1';
        this.dropCount.focus();
    }

    /**
     * Hides the drop dialog and brings back the description info.
     */

    public hideDropDialog(): void {
        Util.fadeOut(this.dropDialog);

        this.page.classList.remove('dimmed');
    }

    /**
     * Removes all the `div` action elements from the list.
     */

    private clear(): void {
        this.list.innerHTML = '';
    }

    /**
     * Callback handler for when an action button has been pressed.
     * @param callback Contains the action that was pressed.
     */

    public onButton(callback: (menuAction: Modules.MenuActions) => void): void {
        this.buttonCallback = callback;
    }

    /**
     * Callback handler for when the drop dialog has been accepted.
     * @param callback Contains the number of items to be dropped.
     */

    public onDrop(callback: (count: number) => void): void {
        this.dropCallback = callback;
    }
}
