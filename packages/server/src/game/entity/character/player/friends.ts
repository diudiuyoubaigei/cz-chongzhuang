import config from '@kaetram/common/config';
import Utils from '@kaetram/common/util/utils';
import { Modules, Opcodes } from '@kaetram/common/network';
import { FriendsPacket } from '@kaetram/common/network/impl';

import type Player from './player';
import type { Friend } from '@kaetram/common/network/impl/friends';

type SyncCallback = (username: string, status: boolean, serverId: number) => void;

export default class Friends {
    // A friend object has a key of the username and a value of the online status
    private list: Friend = {};

    // Usernames of the players that this one doesn't want to hear from.
    private blocked: Set<string> = new Set();

    private loadCallback?: () => void;
    private addCallback?: SyncCallback;
    private removeCallback?: (username: string) => void;
    private statusCallback?: SyncCallback;
    private blockCallback?: (username: string, blocked: boolean) => void;

    public constructor(private player: Player) {}

    /**
     * Loads the list of friends from an array of usernames (received from the database).
     * @param friends Array of usernames containing the friends list.
     * @param blocked Array of usernames that the player has blocked.
     */

    public load(friends: string[] = [], blocked: string[] = []): void {
        // Nothing to load.
        if (friends.length === 0 && blocked.length === 0) return;

        this.blocked = new Set(blocked);

        for (let username of friends) {
            let online = this.player.world.isOnline(username);

            this.list[username] = {
                online,
                serverId: online ? config.serverId : -1
            };
        }

        this.loadCallback?.();
    }

    /**
     * Adds a player (or a username) to the friends list.
     * @param player A player object or a username as a string.
     */

    public add(player: Player | string): void {
        let username = (typeof player === 'string' ? player : player.username).toLowerCase();

        // Check that someone isn't messing with the client input :)
        if (username.length > 32) return this.player.notify('misc:FRIENDS_USERNAME_TOO_LONG');

        if (username === this.player.username) return this.player.notify('misc:FRIENDS_ADD_SELF');

        // Ensure the player is not already on the list.
        if (this.hasFriend(username)) return this.player.notify('misc:FRIENDS_ALREADY_ADDED');

        if (this.hasBlocked(username)) return this.player.notify('先取消屏蔽，再加为好友。');

        // Ensure the player exists.
        this.player.database.exists(username, (exists: boolean) => {
            if (!exists) return this.player.notify('misc:FRIENDS_USER_DOES_NOT_EXIST');

            // Add the friend and check if they are online.
            let online = this.player.world.isOnline(username);

            this.list[username] = {
                online,
                serverId: online ? config.serverId : -1
            };

            // Add the friend to the list and pass on the online status to the client.
            this.addCallback?.(username, this.list[username].online, this.list[username].serverId);

            // If the friend we just added is not online we ask to sync across all servers.
            if (!online) this.sync([username]);
        });
    }

    /**
     * Removes a player (or a username) from the friends list.
     * @param player The player object or a username as a string.
     */

    public remove(player: Player | string): void {
        let username = (typeof player === 'string' ? player : player.username).toLowerCase();

        // No username was found in the list.
        if (!this.hasFriend(username)) return this.player.notify('misc:FRIENDS_NOT_IN_LIST');

        delete this.list[username];

        this.removeCallback?.(username);
    }

    /**
     * Stops hearing from a player. Their messages are hidden and they aren't able to invite us.
     * @param name The username of the player, in any case.
     */

    public block(name: string): void {
        let username = this.sanitize(name);

        if (!username) return;

        if (username === this.player.username.toLowerCase())
            return this.player.notify('不能屏蔽自己。');

        if (this.hasBlocked(username)) return this.player.notify('这个玩家已经在屏蔽名单里了。');

        if (this.blocked.size >= Modules.Constants.MAX_BLOCKED_PLAYERS)
            return this.player.notify(
                `屏蔽名单满了，最多 ${Modules.Constants.MAX_BLOCKED_PLAYERS} 人。`
            );

        this.player.database.exists(username, (exists: boolean) => {
            if (!exists) return this.player.notify('misc:FRIENDS_USER_DOES_NOT_EXIST');

            // Nobody can be both.
            if (this.hasFriend(username)) this.remove(username);

            this.blocked.add(username);
            this.blockCallback?.(username, true);

            this.player.notify(
                `已屏蔽 ${Utils.formatName(username)}，你不会再看到对方的消息和邀请。`
            );
        });
    }

    /**
     * Starts hearing from a player again.
     * @param name The username of the player, in any case.
     */

    public unblock(name: string): void {
        let username = this.sanitize(name);

        if (!this.blocked.delete(username)) return this.player.notify('屏蔽名单里没有这个玩家。');

        this.blockCallback?.(username, false);

        this.player.notify(`已取消屏蔽 ${Utils.formatName(username)}。`);
    }

    /**
     * @param username The username of a player, in any case.
     * @returns Whether we don't want to hear from them.
     */

    public hasBlocked(username: string): boolean {
        return this.blocked.size > 0 && this.blocked.has(username.toLowerCase());
    }

    /**
     * @returns The usernames of everyone that we have blocked.
     */

    public getBlocked(): string[] {
        return [...this.blocked];
    }

    /**
     * Usernames come straight from the client.
     * @returns The username the way that it's stored, empty if it can't be one.
     */

    private sanitize(name: unknown): string {
        if (typeof name !== 'string' || name.length > 32) return '';

        return name.trim().toLowerCase();
    }

    /**
     * Relays a message to the hub to check across all servers whether a list
     * of players are online or not. We use this to synchronize the friends list
     * after we check the current server for online players.
     * @param inactiveFriends Optional parameter that defaults to the
     * current list of inactive friends if not specified.
     */

    public sync(inactiveFriends: string[] = this.getInactiveFriends()): void {
        // Skip if there are no inactive friends.
        if (inactiveFriends.length === 0) return;

        // Relay the message to the hub.
        this.player.world.client.send(
            new FriendsPacket(Opcodes.Friends.Sync, {
                username: this.player.username,
                inactiveFriends
            })
        );
    }

    /**
     * @returns A list of all friends.
     */

    public getFriendsList(): Friend {
        return this.list;
    }

    /**
     * @returns A string list of all the players that are inactive.
     */

    public getInactiveFriends(): string[] {
        return Object.keys(this.list).filter((username) => !this.list[username].online);
    }

    /**
     * @param username String of the username to check if they are a friend.
     * @returns Whether or not the player is a friend.
     */

    public hasFriend(username: string): boolean {
        return username in this.list;
    }

    /**
     * Updates the online status for a friend.
     * @param username The username of the friend.
     * @param status The online status of the friend.
     * @param serverId The server ID of the friend.
     */

    public setStatus(username: string, status: boolean, serverId: number): void {
        let friend = this.list[username];

        if (!friend) return;

        friend.online = status;
        friend.serverId = status ? serverId : -1;

        this.statusCallback?.(username, status, friend.serverId);
    }

    /**
     * Takes a list of active friends and appends it onto the current list.
     * @param list The list of active friends.
     */

    public setActiveFriends(list: Friend): void {
        for (let username in list) {
            let friend = list[username];

            this.setStatus(username, friend.online, friend.serverId);
        }
    }

    /**
     * Callback for when the friends list has finished loading.
     */

    public onLoad(callback: () => void): void {
        this.loadCallback = callback;
    }

    /**
     * Callback for when a friend has been added to the list.
     * @param callback A callback with the username of the friend.
     */

    public onAdd(callback: SyncCallback): void {
        this.addCallback = callback;
    }

    /**
     * Callback for when a friend has been removed from the list.
     * @param callback A callback with the username of the friend.
     */

    public onRemove(callback: (username: string) => void): void {
        this.removeCallback = callback;
    }

    /**
     * An update is passed to the client when a friend has logged in or out.
     * @param callback Contains the username of the friend and their online status.
     */

    public onStatus(callback: SyncCallback): void {
        this.statusCallback = callback;
    }

    /**
     * Callback for when a player has been blocked or isn't any more.
     * @param callback Contains the username and whether they are blocked now.
     */

    public onBlock(callback: (username: string, blocked: boolean) => void): void {
        this.blockCallback = callback;
    }

    /**
     * @returns Serializes the friends list into an array of usernames.
     */

    public serialize(): string[] {
        return Object.keys(this.list);
    }
}
