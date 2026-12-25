import { Packets } from '@kaetram/common/network';

import type App from '../app';
import type {
    AbilityPacketCallback,
    AchievementPacketCallback,
    AnimationPacketCallback,
    BlinkPacketCallback,
    BubblePacketCallback,
    CameraPacketCallback,
    ChatPacketCallback,
    CombatPacketCallback,
    CommandPacketCallback,
    ContainerPacketCallback,
    CountdownPacketCallback,
    CraftingPacketCallback,
    DeathPacketCallback,
    DespawnPacketCallback,
    EffectPacketCallback,
    EnchantPacketCallback,
    EntityListPacketCallback,
    EquipmentPacketCallback,
    ExperiencePacketCallback,
    FriendsPacketCallback,
    GuildPacketCallback,
    PartyPacketCallback,
    DailyPacketCallback,
    ModePacketCallback,
    DivinityPacketCallback,
    LampPacketCallback,
    SpellPacketCallback,
    CollectionPacketCallback,
    AutoLootPacketCallback,
    HandshakePacketCallback,
    HealPacketCallback,
    InterfacePacketCallback,
    LootBagPacketCallback,
    MapPacketCallback,
    MinigamePacketCallback,
    MovementPacketCallback,
    MusicPacketCallback,
    NetworkPacketCallback,
    NotificationPacketCallback,
    NPCPacketCallback,
    OverlayPacketCallback,
    PointerPacketCallback,
    PointsPacketCallback,
    PoisonPacketCallback,
    PVPPacketCallback,
    QuestPacketCallback,
    RankPacketCallback,
    ResourcePacketCallback,
    RespawnPacketCallback,
    SkillPacketCallback,
    SpawnPacketCallback,
    StorePacketCallback,
    SyncPacketCallback,
    TeleportPacketCallback,
    TradePacketCallback,
    UpdatePacketCallback,
    WelcomePacketCallback
} from '@kaetram/common/types/messages/outgoing';
import type { ConnectedPacketCallback } from '@kaetram/common/network/impl/connected';

export default class Messages {
    private messages: (() => ((...data: never[]) => void) | undefined)[] = [];

    private connectedCallback?: ConnectedPacketCallback;
    private handshakeCallback?: HandshakePacketCallback;
    private welcomeCallback?: WelcomePacketCallback;
    private mapCallback?: MapPacketCallback;
    private spawnCallback?: SpawnPacketCallback;
    private equipmentCallback?: EquipmentPacketCallback;
    private entityListCallback?: EntityListPacketCallback;
    private syncCallback?: SyncPacketCallback;
    private movementCallback?: MovementPacketCallback;
    private teleportCallback?: TeleportPacketCallback;
    private despawnCallback?: DespawnPacketCallback;
    private combatCallback?: CombatPacketCallback;
    private animationCallback?: AnimationPacketCallback;
    private pointsCallback?: PointsPacketCallback;
    private networkCallback?: NetworkPacketCallback;
    private chatCallback?: ChatPacketCallback;
    private commandCallback?: CommandPacketCallback;
    private containerCallback?: ContainerPacketCallback;
    private abilityCallback?: AbilityPacketCallback;
    private questCallback?: QuestPacketCallback;
    private achievementCallback?: AchievementPacketCallback;
    private notificationCallback?: NotificationPacketCallback;
    private blinkCallback?: BlinkPacketCallback;
    private healCallback?: HealPacketCallback;
    private experienceCallback?: ExperiencePacketCallback;
    private deathCallback?: DeathPacketCallback;
    private musicCallback?: MusicPacketCallback;
    private npcCallback?: NPCPacketCallback;
    private respawnCallback?: RespawnPacketCallback;
    private tradeCallback?: TradePacketCallback;
    private enchantCallback?: EnchantPacketCallback;
    private guildCallback?: GuildPacketCallback;
    private partyCallback?: PartyPacketCallback;
    private dailyCallback?: DailyPacketCallback;
    private modeCallback?: ModePacketCallback;
    private divinityCallback?: DivinityPacketCallback;
    private lampCallback?: LampPacketCallback;
    private spellCallback?: SpellPacketCallback;
    private collectionCallback?: CollectionPacketCallback;
    private autoLootCallback?: AutoLootPacketCallback;
    private pointerCallback?: PointerPacketCallback;
    private pvpCallback?: PVPPacketCallback;
    private poisonCallback?: PoisonPacketCallback;
    private storeCallback?: StorePacketCallback;
    private overlayCallback?: OverlayPacketCallback;
    private cameraCallback?: CameraPacketCallback;
    private bubbleCallback?: BubblePacketCallback;
    private skillCallback?: SkillPacketCallback;
    private updateCallback?: UpdatePacketCallback;
    private minigameCallback?: MinigamePacketCallback;
    private effectCallback?: EffectPacketCallback;
    private friendsCallback?: FriendsPacketCallback;
    private rankCallback?: RankPacketCallback;
    private craftingCallback?: CraftingPacketCallback;
    private interfaceCallback?: InterfacePacketCallback;
    private lootBagCallback?: LootBagPacketCallback;
    private countdownCallback?: CountdownPacketCallback;
    private resourceCallback?: ResourcePacketCallback;

    /**
     * Do not clutter up the Socket class with callbacks,
     * have this class here until a better method arises in my head.
     *
     * This class should not have any complex functionality, its main
     * role is to provide organization for packets and increase readability
     *
     * Please respect the order of the Packets Enum and arrange functions
     * accordingly.
     */
    public constructor(private app: App) {
        this.messages[Packets.Connected] = () => this.connectedCallback;
        this.messages[Packets.Handshake] = () => this.handshakeCallback;
        this.messages[Packets.Welcome] = () => this.welcomeCallback;
        this.messages[Packets.Spawn] = () => this.spawnCallback;
        this.messages[Packets.Equipment] = () => this.equipmentCallback;
        this.messages[Packets.List] = () => this.entityListCallback;
        this.messages[Packets.Sync] = () => this.syncCallback;
        this.messages[Packets.Movement] = () => this.movementCallback;
        this.messages[Packets.Teleport] = () => this.teleportCallback;
        this.messages[Packets.Despawn] = () => this.despawnCallback;
        this.messages[Packets.Combat] = () => this.combatCallback;
        this.messages[Packets.Animation] = () => this.animationCallback;
        this.messages[Packets.Points] = () => this.pointsCallback;
        this.messages[Packets.Network] = () => this.networkCallback;
        this.messages[Packets.Chat] = () => this.chatCallback;
        this.messages[Packets.Command] = () => this.commandCallback;
        this.messages[Packets.Container] = () => this.containerCallback;
        this.messages[Packets.Ability] = () => this.abilityCallback;
        this.messages[Packets.Quest] = () => this.questCallback;
        this.messages[Packets.Achievement] = () => this.achievementCallback;
        this.messages[Packets.Notification] = () => this.notificationCallback;
        this.messages[Packets.Blink] = () => this.blinkCallback;
        this.messages[Packets.Heal] = () => this.healCallback;
        this.messages[Packets.Experience] = () => this.experienceCallback;
        this.messages[Packets.Death] = () => this.deathCallback;
        this.messages[Packets.Music] = () => this.musicCallback;
        this.messages[Packets.NPC] = () => this.npcCallback;
        this.messages[Packets.Respawn] = () => this.respawnCallback;
        this.messages[Packets.Trade] = () => this.tradeCallback;
        this.messages[Packets.Enchant] = () => this.enchantCallback;
        this.messages[Packets.Guild] = () => this.guildCallback;
        this.messages[Packets.Party] = () => this.partyCallback;
        this.messages[Packets.Daily] = () => this.dailyCallback;
        this.messages[Packets.Mode] = () => this.modeCallback;
        this.messages[Packets.Divinity] = () => this.divinityCallback;
        this.messages[Packets.Lamp] = () => this.lampCallback;
        this.messages[Packets.Spell] = () => this.spellCallback;
        this.messages[Packets.Collection] = () => this.collectionCallback;
        this.messages[Packets.AutoLoot] = () => this.autoLootCallback;
        this.messages[Packets.Pointer] = () => this.pointerCallback;
        this.messages[Packets.PVP] = () => this.pvpCallback;
        this.messages[Packets.Poison] = () => this.poisonCallback;
        this.messages[Packets.Store] = () => this.storeCallback;
        this.messages[Packets.Map] = () => this.mapCallback;
        this.messages[Packets.Overlay] = () => this.overlayCallback;
        this.messages[Packets.Camera] = () => this.cameraCallback;
        this.messages[Packets.Bubble] = () => this.bubbleCallback;
        this.messages[Packets.Skill] = () => this.skillCallback;
        this.messages[Packets.Update] = () => this.updateCallback;
        this.messages[Packets.Minigame] = () => this.minigameCallback;
        this.messages[Packets.Effect] = () => this.effectCallback;
        this.messages[Packets.Friends] = () => this.friendsCallback;
        this.messages[Packets.Rank] = () => this.rankCallback;
        this.messages[Packets.Crafting] = () => this.craftingCallback;
        this.messages[Packets.Interface] = () => this.interfaceCallback;
        this.messages[Packets.LootBag] = () => this.lootBagCallback;
        this.messages[Packets.Countdown] = () => this.countdownCallback;
        this.messages[Packets.Resource] = () => this.resourceCallback;
    }

    /**
     * Parses through the data and calls the appropriate callback.
     * @param data Packet data containing packet opcode and data.
     */

    public handleData(data: [Packets, ...never[]]): void {
        let packet = data.shift()!,
            message = this.messages[packet]();

        if (message && typeof message === 'function')
            message.call(this, ...(data as unknown[] as never[]));
    }

    /**
     * Packet data received in an array format calls `handleData`
     * for each iteration of packet data.
     * @param data Packet data array.
     */

    public handleBulkData(data: [Packets, ...never[]][]): void {
        for (let info of data) this.handleData(info);
    }

    /**
     * Handles the close event when the connection is closed. The reason passed determines
     * what error we display to the user.
     * @param reason UTF8 reason received from the server.
     */

    public handleCloseReason(reason: string): void {
        this.app.toggleLogin(false);

        switch (reason) {
            case 'worldfull': {
                this.app.sendError('服务器满员了！');
                break;
            }

            case 'error': {
                this.app.sendError('服务器返回了错误！');
                break;
            }

            case 'banned': {
                this.app.sendError('你的账号已被封禁！');
                break;
            }

            case 'disabledregister': {
                this.app.sendError('当前不开放注册。');
                break;
            }

            case 'development': {
                this.app.sendError('游戏正处于开发模式。');
                break;
            }

            case 'disallowed': {
                this.app.sendError('服务器暂时不接受连接！');
                break;
            }

            case 'maintenance': {
                this.app.sendError('游戏正在维护。');
                break;
            }

            case 'userexists': {
                this.app.sendError('这个用户名已被注册。');
                break;
            }

            case 'emailexists': {
                this.app.sendError('这个邮箱已被使用。');
                break;
            }

            case 'invalidinput': {
                this.app.sendError('输入的内容无效。用户名只能用中文、字母、数字、空格和下划线。');
                break;
            }

            case 'swappedworlds': {
                this.app.sendError('你刚切换过服务器，请等 15 秒。');
                break;
            }

            case 'loggedin': {
                this.app.sendError('这个账号已经在线了！');
                break;
            }

            case 'invalidlogin': {
                this.app.sendError('用户名或密码不对。');
                break;
            }

            case 'toofast': {
                this.app.sendError('登录太频繁了，请等几秒再试。');
                break;
            }

            case 'timeout': {
                this.app.sendError('你太久没有操作，已断开连接。');
                break;
            }

            case 'updated': {
                this.app.sendError('游戏已更新，请刷新页面。');
                break;
            }

            case 'cheating': {
                this.app.sendError(`和服务器同步时出错了。`);
                break;
            }

            case 'lost': {
                this.app.sendError('和服务器的连接断开了。');
                break;
            }

            case 'toomany': {
                this.app.sendError('你的网络下登录的设备太多了。');
                break;
            }

            case 'ratelimit': {
                this.app.sendError('操作太频繁了。');
                break;
            }

            case 'invalidpassword': {
                this.app.sendError('密码格式无效。');
                break;
            }

            default: {
                this.app.sendError('发生未知错误，请反馈这个问题。');
                break;
            }
        }
    }

    /**
     * Packet callbacks.
     */

    public onConnected(callback: ConnectedPacketCallback): void {
        this.connectedCallback = callback;
    }

    public onHandshake(callback: HandshakePacketCallback): void {
        this.handshakeCallback = callback;
    }

    public onWelcome(callback: WelcomePacketCallback): void {
        this.welcomeCallback = callback;
    }

    public onSpawn(callback: SpawnPacketCallback): void {
        this.spawnCallback = callback;
    }

    public onEquipment(callback: EquipmentPacketCallback): void {
        this.equipmentCallback = callback;
    }

    public onEntityList(callback: EntityListPacketCallback): void {
        this.entityListCallback = callback;
    }

    public onSync(callback: SyncPacketCallback): void {
        this.syncCallback = callback;
    }

    public onMovement(callback: MovementPacketCallback): void {
        this.movementCallback = callback;
    }

    public onTeleport(callback: TeleportPacketCallback): void {
        this.teleportCallback = callback;
    }

    public onDespawn(callback: DespawnPacketCallback): void {
        this.despawnCallback = callback;
    }

    public onCombat(callback: CombatPacketCallback): void {
        this.combatCallback = callback;
    }

    public onAnimation(callback: AnimationPacketCallback): void {
        this.animationCallback = callback;
    }

    public onPoints(callback: PointsPacketCallback): void {
        this.pointsCallback = callback;
    }

    public onNetwork(callback: NetworkPacketCallback): void {
        this.networkCallback = callback;
    }

    public onChat(callback: ChatPacketCallback): void {
        this.chatCallback = callback;
    }

    public onCommand(callback: CommandPacketCallback): void {
        this.commandCallback = callback;
    }

    public onContainer(callback: ContainerPacketCallback): void {
        this.containerCallback = callback;
    }

    public onAbility(callback: AbilityPacketCallback): void {
        this.abilityCallback = callback;
    }

    public onQuest(callback: QuestPacketCallback): void {
        this.questCallback = callback;
    }

    public onAchievement(callback: AchievementPacketCallback): void {
        this.achievementCallback = callback;
    }

    public onNotification(callback: NotificationPacketCallback): void {
        this.notificationCallback = callback;
    }

    public onBlink(callback: BlinkPacketCallback): void {
        this.blinkCallback = callback;
    }

    public onHeal(callback: HealPacketCallback): void {
        this.healCallback = callback;
    }

    public onExperience(callback: ExperiencePacketCallback): void {
        this.experienceCallback = callback;
    }

    public onDeath(callback: DeathPacketCallback): void {
        this.deathCallback = callback;
    }

    public onMusic(callback: MusicPacketCallback): void {
        this.musicCallback = callback;
    }

    public onNPC(callback: NPCPacketCallback): void {
        this.npcCallback = callback;
    }

    public onRespawn(callback: RespawnPacketCallback): void {
        this.respawnCallback = callback;
    }

    public onTrade(callback: TradePacketCallback): void {
        this.tradeCallback = callback;
    }

    public onEnchant(callback: EnchantPacketCallback): void {
        this.enchantCallback = callback;
    }

    public onGuild(callback: GuildPacketCallback): void {
        this.guildCallback = callback;
    }

    public onParty(callback: PartyPacketCallback): void {
        this.partyCallback = callback;
    }

    public onDaily(callback: DailyPacketCallback): void {
        this.dailyCallback = callback;
    }

    public onCollection(callback: CollectionPacketCallback): void {
        this.collectionCallback = callback;
    }

    public onAutoLoot(callback: AutoLootPacketCallback): void {
        this.autoLootCallback = callback;
    }

    public onSpell(callback: SpellPacketCallback): void {
        this.spellCallback = callback;
    }

    public onLamp(callback: LampPacketCallback): void {
        this.lampCallback = callback;
    }

    public onDivinity(callback: DivinityPacketCallback): void {
        this.divinityCallback = callback;
    }

    public onMode(callback: ModePacketCallback): void {
        this.modeCallback = callback;
    }

    public onPointer(callback: PointerPacketCallback): void {
        this.pointerCallback = callback;
    }

    public onPVP(callback: PVPPacketCallback): void {
        this.pvpCallback = callback;
    }

    public onPoison(callback: PoisonPacketCallback): void {
        this.poisonCallback = callback;
    }

    public onStore(callback: StorePacketCallback): void {
        this.storeCallback = callback;
    }

    public onMap(callback: MapPacketCallback): void {
        this.mapCallback = callback;
    }

    public onOverlay(callback: OverlayPacketCallback): void {
        this.overlayCallback = callback;
    }

    public onCamera(callback: CameraPacketCallback): void {
        this.cameraCallback = callback;
    }

    public onBubble(callback: BubblePacketCallback): void {
        this.bubbleCallback = callback;
    }

    public onSkill(callback: SkillPacketCallback): void {
        this.skillCallback = callback;
    }

    public onUpdate(callback: UpdatePacketCallback): void {
        this.updateCallback = callback;
    }

    public onMinigame(callback: MinigamePacketCallback): void {
        this.minigameCallback = callback;
    }

    public onEffect(callback: EffectPacketCallback): void {
        this.effectCallback = callback;
    }

    public onFriends(callback: FriendsPacketCallback): void {
        this.friendsCallback = callback;
    }

    public onRank(callback: RankPacketCallback): void {
        this.rankCallback = callback;
    }

    public onCrafting(callback: CraftingPacketCallback): void {
        this.craftingCallback = callback;
    }

    public onInterface(callback: InterfacePacketCallback): void {
        this.interfaceCallback = callback;
    }

    public onLootBag(callback: LootBagPacketCallback): void {
        this.lootBagCallback = callback;
    }

    public onCountdown(callback: CountdownPacketCallback): void {
        this.countdownCallback = callback;
    }

    public onResource(callback: ResourcePacketCallback): void {
        this.resourceCallback = callback;
    }
}
