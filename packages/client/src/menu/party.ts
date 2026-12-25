import Util from '../utils/util';

import { Modules, Opcodes, Packets } from '@kaetram/common/network';

import type Game from '../game';
import type { PartyMember, PartyPacketData } from '@kaetram/common/network/impl/party';
import type { PartyPacket } from '@kaetram/common/types/messages/incoming';

// A question that the player has to respond to within a certain time.
interface Prompt {
    text: string;
    accept: string;
    decline: string;
    expiration: number;
    username?: string; // Only for invites.
    callback: (accepted: boolean) => void;
}

/**
 * The party is a page in the social menu, next to the list of friends. Invites
 * and ready checks are displayed on top of everything regardless of the menu.
 */

export default class Party {
    // Tabs used to switch between friends and the party.
    private friendsTab: HTMLElement = document.querySelector('#friends-tab')!;
    private partyTab: HTMLElement = document.querySelector('#party-tab')!;
    private friendsPage: HTMLElement = document.querySelector('#friends-page')!;
    private page: HTMLElement = document.querySelector('#party-page')!;

    // Displayed depending on whether or not the player is in a party.
    private empty: HTMLElement = document.querySelector('#party-empty')!;
    private info: HTMLElement = document.querySelector('#party-info')!;

    private list: HTMLUListElement = document.querySelector('#party-members')!;
    private experience: HTMLInputElement = document.querySelector('#party-experience')!;
    private loot: HTMLSelectElement = document.querySelector('#party-loot')!;
    private readyButton: HTMLButtonElement = document.querySelector('#party-ready')!;

    private invite: HTMLElement = document.querySelector('#party-invite')!;
    private inviteInput: HTMLInputElement = document.querySelector('#party-invite-input')!;
    private invites: HTMLInputElement = document.querySelector('#party-invites')!;

    private chatLog: HTMLElement = document.querySelector('#party-chat-log')!;
    private chatInput: HTMLInputElement = document.querySelector('#party-chat-input')!;

    // The question that is currently being displayed is the first one in the list.
    private prompt: HTMLElement = document.querySelector('#party-prompt')!;
    private prompts: Prompt[] = [];
    private promptTimeout?: number;

    private members: PartyMember[] = [];
    private leader = '';

    public constructor(private game: Game) {
        this.friendsTab.addEventListener('click', () => this.select(false));
        this.partyTab.addEventListener('click', () => this.select(true));

        this.onClick('#party-create', () => this.send({ opcode: Opcodes.Party.Create }));
        this.onClick('#party-leave', () => this.send({ opcode: Opcodes.Party.Leave }));
        this.onClick('#party-ready', () => this.send({ opcode: Opcodes.Party.Ready }));
        this.onClick('#party-invite-button', () => this.handleInvite());

        this.experience.addEventListener('change', () => this.handleRules());
        this.loot.addEventListener('change', () => this.handleRules());
        this.invites.addEventListener('change', () => this.handleInvites());

        this.onClick('#party-prompt-accept', () => this.respond(true));
        this.onClick('#party-prompt-decline', () => this.respond(false));

        this.invites.checked = game.storage.getSettings().partyInvites !== false;
    }

    /**
     * Handles everything that the server lets us know about the party.
     * @param opcode The type of information that we have received.
     * @param info Contains the information itself.
     */

    public handle(opcode: Opcodes.Party, info: PartyPacketData): void {
        switch (opcode) {
            case Opcodes.Party.Update: {
                return this.update(info);
            }

            case Opcodes.Party.Chat: {
                return this.handleChat(info);
            }

            case Opcodes.Party.Invite: {
                let username = info.username!;

                // Being invited again replaces the invite that we haven't responded to.
                this.removePrompts((prompt) => prompt.username === username);

                return this.ask({
                    text: `${Util.formatName(username)} 邀请你加入队伍`,
                    accept: '接受',
                    decline: '拒绝',
                    expiration: Date.now() + info.duration!,
                    username,
                    callback: (accepted) =>
                        this.send({
                            opcode: accepted ? Opcodes.Party.Accept : Opcodes.Party.Decline,
                            username
                        })
                });
            }

            case Opcodes.Party.Ready: {
                // The leader is the one asking.
                if (this.isLeader()) return;

                return this.ask({
                    text: '队长问：准备好了吗？',
                    accept: '准备好了',
                    decline: '还没好',
                    expiration: Date.now() + info.duration!,
                    callback: (ready) => this.send({ opcode: Opcodes.Party.Answer, ready })
                });
            }
        }
    }

    /**
     * Called once the player has logged in, the server doesn't know about our settings.
     */

    public load(): void {
        if (!this.invites.checked) this.handleInvites();
    }

    /**
     * Displays the current state of the party.
     * @param info Contains the members and the rules, it's empty if we aren't in a party.
     */

    private update(info: PartyPacketData): void {
        let wasInParty = this.members.length > 0,
            isMember = !!info.members;

        this.members = info.members || [];
        this.leader = info.leader || '';

        // The messages of the previous party aren't relevant anymore.
        if (isMember !== wasInParty) this.chatLog.innerHTML = '';

        // There's no use in accepting another invite, neither is there in a ready check of a former party.
        this.removePrompts((prompt) => isMember === !!prompt.username);

        this.empty.hidden = isMember;
        this.info.hidden = !isMember;

        // Anyone can invite others as long as they're not in a party, afterwards it's up to the leader.
        this.invite.hidden = isMember && !this.isLeader();

        this.list.innerHTML = '';

        if (!isMember) return;

        this.experience.checked = info.sharedExperience!;
        this.loot.value = `${info.lootMode!}`;

        this.experience.disabled = !this.isLeader();
        this.loot.disabled = !this.isLeader();
        this.readyButton.hidden = !this.isLeader() || this.members.length < 2;

        for (let member of this.members) this.list.append(this.createMember(member));
    }

    /**
     * Creates an element for the list of members.
     * @param member Contains the name and status of the member.
     * @returns A list element, for the leader it has buttons to manage the member.
     */

    private createMember({ username, level, ready }: PartyMember): HTMLElement {
        let element = document.createElement('li'),
            name = document.createElement('p'),
            status = document.createElement('p');

        element.classList.add('slice-list-item');

        name.textContent = Util.formatName(username, 14);
        name.classList.add('party-name');

        if (username === this.leader) name.classList.add('party-leader');

        status.textContent = ready === undefined ? `${level} 级` : ready ? '准备好了' : '还没好';

        if (ready !== undefined) status.classList.add(ready ? 'text-green' : 'text-red');

        element.append(name, status);

        // The leader is able to manage everyone but themselves.
        if (this.isLeader() && username !== this.leader)
            element.append(
                this.createButton('让位', { opcode: Opcodes.Party.Promote, username }),
                this.createButton('请出', { opcode: Opcodes.Party.Kick, username })
            );

        return element;
    }

    /**
     * Creates a small button that sends a packet when it's pressed.
     * @param text The text displayed on the button.
     * @param packet The packet that is sent to the server.
     * @returns A button element.
     */

    private createButton(text: string, packet: PartyPacket): HTMLElement {
        let button = document.createElement('button');

        button.classList.add('slice-button', 'party-small-button');
        button.textContent = text;
        button.addEventListener('click', () => this.send(packet));

        return button;
    }

    /**
     * Adds a message to the chat of the party, and to the regular
     * chat such that it's visible while the menu is closed.
     * @param info Contains the message, and who sent it unless it's from the game.
     */

    private handleChat({ username, message }: PartyPacketData): void {
        let element = document.createElement('p'),
            source = username ? Util.formatName(username) : '系统';

        // The server has sanitized the message.
        element.innerHTML = `${source} » ${message}`;

        this.chatLog.append(element);
        this.chatLog.scrollTop = this.chatLog.scrollHeight;

        this.game.input.chatHandler.add(`[队伍] ${source}`, message!, '#8fd3ff');
    }

    /**
     * Invites the player whose name has been entered.
     */

    private handleInvite(): void {
        let username = this.inviteInput.value.trim();

        this.inviteInput.value = '';

        if (username) this.send({ opcode: Opcodes.Party.Invite, username });
    }

    /**
     * Sends the rules selected by the leader to the server.
     */

    private handleRules(): void {
        this.send({
            opcode: Opcodes.Party.Rules,
            sharedExperience: this.experience.checked,
            lootMode: parseInt(this.loot.value)
        });
    }

    /**
     * Stores whether we want to receive invites and lets the server know.
     */

    private handleInvites(): void {
        this.game.storage.setPartyInvites(this.invites.checked);

        this.send({ opcode: Opcodes.Party.Settings, invites: this.invites.checked });
    }

    /**
     * Handles the keys pressed while one of the input fields is being used.
     * @param key The key that was pressed.
     */

    public keyDown(key: string): void {
        if (key === 'Escape') return (document.activeElement as HTMLElement).blur();
        if (key !== 'Enter') return;

        if (document.activeElement === this.inviteInput) return this.handleInvite();

        let message = this.chatInput.value;

        this.chatInput.value = '';

        if (message.trim()) this.send({ opcode: Opcodes.Party.Chat, message });
    }

    /**
     * Displays a question once the ones before it have been answered.
     * @param prompt Contains the text and what to do with the response.
     */

    private ask(prompt: Prompt): void {
        this.prompts.push(prompt);

        if (this.prompts.length === 1) this.showPrompt();
    }

    /**
     * Displays the first question in the list that hasn't expired yet.
     */

    private showPrompt(): void {
        window.clearTimeout(this.promptTimeout);

        this.prompts = this.prompts.filter(({ expiration }) => expiration > Date.now());

        let [prompt] = this.prompts;

        if (!prompt) return Util.fadeOut(this.prompt);

        this.setText('#party-prompt-text', prompt.text);
        this.setText('#party-prompt-accept', prompt.accept);
        this.setText('#party-prompt-decline', prompt.decline);

        Util.fadeIn(this.prompt);

        this.promptTimeout = window.setTimeout(
            () => this.showPrompt(),
            prompt.expiration - Date.now() + 1
        );
    }

    /**
     * Responds to the question that's being displayed and moves on to the next one.
     * @param accepted Which one of the two buttons was pressed.
     */

    private respond(accepted: boolean): void {
        this.prompts.shift()?.callback(accepted);

        this.showPrompt();
    }

    /**
     * Gets rid of questions that have become irrelevant.
     * @param condition Determines whether a question has to be removed.
     */

    private removePrompts(condition: (prompt: Prompt) => boolean): void {
        if (!this.prompts.some((prompt) => condition(prompt))) return;

        this.prompts = this.prompts.filter((prompt) => !condition(prompt));

        this.showPrompt();
    }

    /**
     * Switches between the pages of the social menu.
     * @param party Whether to display the party or the friends.
     */

    private select(party: boolean): void {
        this.friendsTab.classList.toggle('active', !party);
        this.partyTab.classList.toggle('active', party);

        this.friendsPage.hidden = party;
        this.page.hidden = !party;
    }

    /**
     * @returns Whether the player is typing into one of the input fields.
     */

    public isInputActive(): boolean {
        return (
            document.activeElement === this.chatInput || document.activeElement === this.inviteInput
        );
    }

    /**
     * @returns Whether we are the leader of the party.
     */

    private isLeader(): boolean {
        return !!this.leader && this.leader === this.game.player.name.toLowerCase();
    }

    private send(packet: PartyPacket): void {
        this.game.socket.send(Packets.Party, packet);
    }

    private onClick(selector: string, callback: () => void): void {
        document.querySelector(selector)!.addEventListener('click', callback);
    }

    private setText(selector: string, text: string): void {
        document.querySelector(selector)!.textContent = text;
    }
}
