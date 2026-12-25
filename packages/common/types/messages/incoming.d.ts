import type { Modules, Opcodes } from '../../network';
import type { AutoLootSettings } from '../../util/autoloot';

/**
 * Packet interfaces of data being sent from the client to the server.
 */

export type { HandshakePacket } from '../../network/impl/handshake';

export { TradePacket } from '../../network/impl/trade';

export interface LoginPacket {
    opcode: Opcodes.Login;
    username?: string;
    password?: string;
    email?: string;
}

export interface EquipmentPacket {
    opcode: Opcodes.Equipment;
    type?: Modules.Equipment;
    style?: Modules.AttackStyle;
}

export interface ReadyPacket {
    regionsLoaded: number;
    userAgent: string;
}

export interface MovementPacket {
    opcode: Opcodes.Movement;
    requestX?: number;
    requestY?: number;
    playerX?: number;
    playerY?: number;
    nextGridX?: number;
    nextGridY?: number;
    movementSpeed?: number;
    targetInstance?: string;
    following?: boolean;
    orientation?: Modules.Orientation;
    frozen?: boolean;
    direction?: Modules.Orientation;
    running?: boolean;
    timestamp?: number;
}

export interface ProjectilePacket {
    opcode: Opcodes.Projectile;
    instance: string;
    target: string;
}

export interface ContainerPacket {
    opcode: Opcodes.Container; // The action we're performing.
    type: Modules.ContainerType; // Container the action is taking place in.
    fromContainer: Modules.ContainerType; // Container the item is coming from.
    fromIndex?: number;
    toContainer?: Modules.ContainerType; // Container the item is going to.
    value?: number; // Can be either the count or the index of the item.
}

export interface AbilityPacket {
    opcode: Opcodes.Ability;
    key: string;
    index?: number;
}

export interface EnchantPacket {
    opcode: Opcodes.Enchant;
    index?: number;
    shardIndex?: number;
}

export interface GuildPacket {
    opcode: Opcodes.Guild;
    identifier?: string;
    from?: number;
    to?: number;
    name?: string;
    colour?: Modules.BannerColour;
    outline?: Modules.BannerOutline;
    outlineColour?: Modules.BannerColour;
    crest?: Modules.BannerCrests;
    message?: string;
    username?: string;
}

export interface AutoLootPacket {
    opcode: Opcodes.AutoLoot;
    settings?: Partial<AutoLootSettings>;
}

export interface CollectionPacket {
    opcode: Opcodes.Collection;
    key?: string; // The monster that the player wants to know more about.
}

export interface SpellPacket {
    key: string;
}

export interface LampPacket {
    experience: number; // Identifies the kind of lamp that is used.
    skill: Modules.Skills;
}

export interface DivinityPacket {
    opcode: Opcodes.Divinity;
    key?: string; // The ability to switch on or off.
    index?: number; // The slot in the inventory to offer, everything if there is none.
}

export interface ModePacket {
    mode: number; // Combination of `Modules.GameModes`.
}

export interface DailyPacket {
    opcode: Opcodes.Daily;
    notify?: boolean;
}

export interface PartyPacket {
    opcode: Opcodes.Party;
    username?: string; // Player that we are inviting, kicking, or promoting.
    instance?: string; // Player that we are inviting from the interact menu.
    sharedExperience?: boolean;
    lootMode?: Modules.LootMode;
    ready?: boolean;
    message?: string;
    invites?: boolean; // Whether the player wants to receive party invites.
}

export interface WarpPacket {
    id: number;
}

export interface StorePacket {
    opcode: Opcodes.Store;
    key: string; // The shop's key.
    index: number; // Index of the item we are working with.
    count: number; // How many of the item we are trying to buy/sell
}

export interface FriendsPacket {
    opcode: Opcodes.Friends;
    username: string;
}

export interface CraftingPacket {
    opcode: Opcodes.Crafting;
    key?: string;
    count?: number;
}

export interface LootBagPacket {
    opcode: Opcodes.LootBag;
    index?: number;
}

export interface PetPacket {
    opcode: Opcodes.Pet;
}
