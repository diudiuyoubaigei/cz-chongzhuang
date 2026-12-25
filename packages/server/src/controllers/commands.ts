import Formulas from '../info/formulas';
import Item from '../game/entity/objects/item';
import Character from '../game/entity/character/character';
import Items from '../../data/items.json';

import log from '@kaetram/common/util/log';
import Utils from '@kaetram/common/util/utils';
import Filter from '@kaetram/common/util/filter';
import { Modules, Opcodes } from '@kaetram/common/network';
import {
    CommandPacket,
    DespawnPacket,
    NPCPacket,
    SpawnPacket,
    StorePacket
} from '@kaetram/common/network/impl';

import type Region from '../game/map/region';
import type Entity from '../game/entity/entity';
import type Mob from '../game/entity/character/mob/mob';
import type Player from '../game/entity/character/player/player';
import type Quest from '../game/entity/character/player/quest/quest';
import type Skill from '../game/entity/character/player/skill/skill';
import type Achievement from '../game/entity/character/player/achievement/achievement';

export default class Commands {
    private world;
    private entities;

    public constructor(private player: Player) {
        let { world } = player;

        this.world = world;
        this.entities = world.entities;
    }

    public parse(rawText: string): void {
        let blocks = rawText.slice(1).split(' ');

        if (blocks.length === 0) return;

        let command = blocks.shift()!;

        this.handlePlayerCommands(command, blocks);
        this.handleModeratorCommands(command, blocks);
        this.handleAdminCommands(command, blocks);
    }

    /**
     * Commands that are accessible to all the players.
     * @param command The command that was entered.
     * @param blocks Associated string blocks after the command.
     */

    private async handlePlayerCommands(command: string, blocks: string[]): Promise<void> {
        switch (command) {
            case 'players': {
                let players = this.world.entities.getPlayerUsernames(),
                    population = players.length;

                this.player.notify(`当前有 ${population} 人在线。`);

                // Show the names of the players that are online.
                if (this.player.isAdmin()) this.player.notify(players.join(', '));

                return;
            }

            case 'coords': {
                return this.player.notify(`坐标 ${this.player.x}, ${this.player.y}`);
            }

            case 'g':
            case 'gc':
            case 'global': {
                return this.player.chat(
                    Filter.clean(blocks.join(' ')),
                    true,
                    false,
                    'rgba(191, 161, 63, 1.0)'
                );
            }

            case 'p':
            case 'party': {
                return this.player.world.parties.chat(this.player, blocks.join(' '));
            }

            case 'pm':
            case 'msg': {
                let asterikBlocks = blocks.join(' ').split('*'),
                    [, username] = asterikBlocks;

                if (!username) return;

                let message = blocks.slice(username.split(' ').length).join(' ');

                this.player.sendPrivateMessage(username.toLowerCase(), message);

                break;
            }

            case 'block': {
                return this.player.friends.block(blocks.join(' '));
            }

            case 'unblock': {
                return this.player.friends.unblock(blocks.join(' '));
            }

            case 'ping': {
                this.player.ping();
                break;
            }

            case 'guild': {
                let subCommand = blocks.shift()!;

                if (!this.player.guild) return this.player.notify('你还没有加入公会。');

                switch (subCommand) {
                    case 'kick': {
                        let username = blocks.join(' ');

                        if (!username)
                            return this.player.notify('命令格式不对，应为 /guild kick [username]');

                        this.world.guilds.kick(this.player, username);

                        this.player.notify(`你已将 ${username} 踢出公会。`);

                        break;
                    }

                    case 'rank': {
                        let rank = blocks.shift()!,
                            username = blocks.join(' ');

                        if (!rank || !username)
                            return this.player.notify(
                                '命令格式不对，应为 /guild rank [rank 0-6] [username]'
                            );

                        // Prevent the player from setting the rank to landlord.
                        if (parseInt(rank) === 7 || rank === 'landlord')
                            return this.player.notify('不能把职位设为会长。');

                        let guild = await this.world.guilds.getGuild(this.player.guild);

                        if (!guild) return this.player.notify('你还没有加入公会。');

                        let member = await this.world.guilds.getMember(guild, username);

                        if (!member) return this.player.notify(`找不到名叫 ${username} 的成员。`);

                        this.world.guilds.setRank(guild, this.player, member, parseInt(rank));

                        this.player.notify(`你已将 ${username} 的职位设为 ${rank}。`);

                        break;
                    }
                }

                break;
            }
        }
    }

    /**
     * Commands only accessible to moderators and administrators.
     * @param command The command that was entered.
     * @param blocks The associated string blocks after the command.
     */

    private handleModeratorCommands(command: string, blocks: string[]): void {
        if (!this.player.isMod() && !this.player.isAdmin() && !this.player.isHollowAdmin()) return;

        switch (command) {
            case 'mute':
            case 'ban': {
                let duration = parseInt(blocks.shift()!),
                    targetName = blocks.join(' ').toLowerCase();

                if (!duration || !targetName)
                    return this.player.notify(
                        '命令格式不对，应为 /ban(mute) [duration] [username]'
                    );

                // Prevent banning yourself.
                if (targetName === this.player.username)
                    return this.player.notify(`别闹，你不能封禁自己。`);

                let user: Player = this.world.getPlayerByName(targetName);

                if (!user) return this.player.notify(`找不到玩家 ${targetName}。`);

                // Moderators can only mute/ban people within certain limits.
                if (this.player.isMod()) {
                    if (command === 'mute' && duration > 168) duration = 168;
                    if (command === 'ban' && duration > 72) duration = 72;
                }

                let hours = duration;

                // Convert hours to milliseconds.
                duration *= 60 * 60 * 1000;

                let timeFrame = Date.now() + duration;

                if (command === 'mute') {
                    user.mute = timeFrame;
                    user.save();

                    this.player.notify(`${user.username} 已被禁言 ${hours} 小时。`);
                } else if (command === 'ban') {
                    user.ban = timeFrame;

                    user.connection.sendUTF8('ban');
                    user.connection.close('banned');

                    this.player.notify(`${user.username} 已被封禁 ${hours} 小时。`);
                }

                return;
            }

            case 'unmute': {
                let uTargetName = blocks.join(' '),
                    uUser = this.world.getPlayerByName(uTargetName);

                if (!uTargetName) return this.player.notify(`找不到玩家 ${uTargetName}。`);

                uUser.mute = Date.now() - 3600;

                uUser.save();

                this.player.notify(`${uUser.username} 已解除禁言。`);

                return;
            }

            case 'kick':
            case 'forcekick': {
                let username = blocks.join(' ');

                if (!username) return this.player.notify(`命令格式不对，应为 /kick username`);

                let player = this.world.getPlayerByName(username);

                if (!player) return this.player.notify(`找不到玩家 ${username}。`);

                player.connection.close(
                    `${this.player.username} kicked ${username}`,
                    command === 'forcekick'
                );

                break;
            }

            case 'jail': {
                let duration = parseInt(blocks.shift()!),
                    username = blocks.join(' ');

                if (!duration || !username)
                    return this.player.notify('命令格式不对，应为 /jail [duration] [username]');

                let player = this.world.getPlayerByName(username);

                if (!player) return this.player.notify(`找不到玩家 ${username}。`);

                // Limit the duration of the jail sentence for mods.
                if (this.player.isMod() && duration > 12) duration = 12;

                let hours = duration;

                // Convert hours to milliseconds.
                duration *= 60 * 60 * 1000;

                player.jail = Date.now() + duration;
                player.sendToSpawn();

                player.notify(`你被关了 ${hours} 小时禁闭。`, 'crimsonred');
                this.player.notify(`${player.username} 被关了 ${hours} 小时禁闭。`);

                break;
            }

            case 'unjail': {
                let username = blocks.join(' ');

                if (!username) return this.player.notify(`命令格式不对，应为 /unjail [username]`);

                let player = this.world.getPlayerByName(username);

                if (!player) return this.player.notify(`找不到玩家 ${username}。`);

                player.jail = 0;
                player.sendToSpawn();

                player.notify(`你被放出来了。`);
                this.player.notify(`${player.username} 已被放出。`);
            }
        }
    }

    /**
     * The commands only accessible to administrators.
     * @param command The command that was entered.
     * @param blocks The associated string blocks after the command.
     */

    private handleAdminCommands(command: string, blocks: string[]): void {
        if (!this.player.isAdmin()) return;

        let username: string,
            player: Player,
            x: number,
            y: number,
            instance: string,
            target: string,
            key: string,
            entity: Character,
            targetEntity: Character,
            questKey: string,
            quest: Quest,
            achievementKey: string,
            achievement: Achievement,
            region: Region,
            item: Item;

        switch (command) {
            case 'spawn': {
                let key = blocks.shift(),
                    count = parseInt(blocks.shift()!);

                if (!key) return;

                if (!count) count = 1;

                item = new Item(key, -1, -1, true, 1);

                if (!item.exists) return this.player.notify(`没有代号为 ${key} 的物品。`);

                item.count = count;

                this.player.inventory.add(item);

                return;
            }

            case 'take': {
                let index = parseInt(blocks.shift()!),
                    container = blocks.shift()!,
                    username = blocks.join(' ');

                if (!index || !username)
                    return this.player.notify(
                        '命令格式不对，应为 /take [index] [container=bank/inventory] [username]'
                    );

                let player = this.world.getPlayerByName(username);

                if (!player) return this.player.notify(`找不到玩家 ${username}。`);

                let containerType = container === 'inventory' ? player.inventory : player.bank,
                    slot = containerType.get(index);

                if (!slot.key)
                    return this.player.notify(`玩家 ${username} 的第 ${index} 格没有物品。`);

                containerType.remove(index, slot.count);

                this.player.notify(`从 ${username} 那里拿走了 ${slot.key} ×${slot.count}。`);

                return;
            }

            case 'takeitem': {
                let key = blocks.shift(),
                    count = parseInt(blocks.shift()!),
                    container = blocks.shift()!,
                    username = blocks.join(' ');

                if (!key || !username || (container !== 'inventory' && container !== 'bank'))
                    return this.player.notify(
                        '命令格式不对，应为 /takeitem [key] [count] [container=bank/inventory] [username]'
                    );

                let player = this.world.getPlayerByName(username);

                if (!player) return this.player.notify(`找不到玩家 ${username}。`);

                let containerType = container === 'inventory' ? player.inventory : player.bank;

                containerType.removeItem(key, count);

                this.player.notify(`从 ${username} 那里拿走了 ${key} ×${count}。`);

                return;
            }

            case 'copybank':
            case 'copyinventory': {
                let username = blocks.join(' ');

                if (!username) return this.player.notify('命令格式不对，应为 /copybank [username]');

                let player = this.world.getPlayerByName(username);

                if (!player) return this.player.notify(`玩家 ${username} 不在线。`);

                if (command === 'copybank') {
                    this.player.bank.empty();

                    player.bank.forEachSlot((slot) =>
                        this.player.bank.add(this.player.bank.getItem(slot))
                    );
                } else {
                    this.player.inventory.empty();

                    player.inventory.forEachSlot((slot) =>
                        this.player.inventory.add(this.player.inventory.getItem(slot))
                    );
                }

                this.player.notify(`已复制 ${username} 的 ${command}。`);

                break;
            }

            case 'drop': {
                let key = blocks.shift(),
                    count = parseInt(blocks.shift()!);

                if (!key) return;

                if (!count) count = 1;

                this.world.entities.spawnItem(key, this.player.x, this.player.y, true, count);

                break;
            }

            case 'remove': {
                let key = blocks.shift(),
                    count = parseInt(blocks.shift()!);

                if (!key || !count) return;

                this.player.inventory.removeItem(key, count);

                return;
            }

            case 'empty': {
                return this.player.inventory.empty();
            }

            case 'teleport': {
                let x = parseInt(blocks.shift()!),
                    y = parseInt(blocks.shift()!),
                    withAnimation = parseInt(blocks.shift()!);

                if (x && y) this.player.teleport(x, y, !!withAnimation, false, true);

                return;
            }

            case 'teletome': {
                username = blocks.join(' ');
                player = this.world.getPlayerByName(username);

                player?.teleport(this.player.x, this.player.y, false, false, true);

                return;
            }

            case 'teleto': {
                username = blocks.join(' ');
                player = this.world.getPlayerByName(username);

                if (player) this.player.teleport(player.x, player.y, false, false, true);

                return;
            }

            case 'immortal':
            case 'nohit':
            case 'invincible': {
                if (this.player.status.has(Modules.Effects.Invincible)) {
                    this.player.status.remove(Modules.Effects.Invincible);

                    this.player.notify('无敌已关闭。');
                } else {
                    this.player.status.add(Modules.Effects.Invincible);

                    this.player.notify('无敌已开启。');
                }
                return;
            }

            case 'mob': {
                target = blocks.shift()!;

                if (!target) return this.player.notify('没有指定怪物。');

                this.entities.spawnMob(target, this.player.x, this.player.y);

                return;
            }

            case 'allattack': {
                region = this.world.map.regions.get(this.player.region);
                target = blocks.shift()!;

                if (!target)
                    return this.player.notify(`命令格式不对，应为 /allattack [target_instance]`);

                if (!region) return this.player.notify('找不到所在区域。');

                targetEntity = this.entities.get(target) as Character;

                if (!targetEntity) return;

                region.forEachEntity((entity: Entity) => {
                    if (!entity.isMob() || entity.instance === target) return;

                    entity.combat.attack(targetEntity);
                });

                break;
            }

            case 'pointer': {
                if (blocks.length > 1) {
                    let posX = parseInt(blocks.shift()!),
                        posY = parseInt(blocks.shift()!);

                    if (!posX || !posY) return;

                    this.player.pointer({
                        type: Opcodes.Pointer.Location,
                        instance: this.player.instance,
                        x: posX,
                        y: posY
                    });
                } else {
                    let instance = blocks.shift()!;

                    if (!instance) return;

                    this.player.pointer(
                        {
                            type: Opcodes.Pointer.Entity,
                            instance
                        },
                        false
                    );
                }

                return;
            }

            case 'teleall': {
                this.entities.forEachPlayer((player: Player) => {
                    player.teleport(this.player.x, this.player.y, false, false, true);
                });

                return;
            }

            case 'getregion': {
                this.player.notify(`当前区域 ${this.player.region}`);
                return;
            }

            case 'debug': {
                this.player.send(new CommandPacket({ command: 'debug' }));

                return;
            }

            case 'addexp':
            case 'addexperience': {
                key = blocks.shift()!;
                x = parseInt(blocks.shift()!);

                if (!key || !x) return;

                key = key.charAt(0).toUpperCase() + key.slice(1);

                this.player.skills
                    .get(Modules.Skills[key as keyof typeof Modules.Skills])
                    ?.addExperience(x);

                return;
            }

            case 'setlevel': {
                key = blocks.shift()!;
                x = parseInt(blocks.shift()!);
                username = blocks.join(' ');

                if (!username || !key || !x)
                    return this.player.notify(
                        '命令格式不对，应为 /setlevel [skill] [level] [username]'
                    );

                player = this.world.getPlayerByName(username);

                if (!player) return this.player.notify(`玩家 ${username} 不在线。`);

                key = key.charAt(0).toUpperCase() + key.slice(1);

                let skill = player.skills.get(Modules.Skills[key as keyof typeof Modules.Skills]);

                if (!skill) return this.player.notify('技能无效。');

                if (x < skill.level) {
                    skill.setExperience(0);
                    skill.addExperience(0);
                } else skill.addExperience(Formulas.levelsToExperience(skill.level, x));

                return;
            }

            case 'resetskills': {
                // Skills aren't meant to go backwards so you gotta sync and stuff lmao.
                this.player.skills.forEachSkill((skill: Skill) => {
                    skill.setExperience(0);
                    skill.addExperience(0);
                });
                this.player.skills.sync();
                break;
            }

            case 'max': {
                this.player.skills.forEachSkill((skill: Skill) => {
                    skill.setExperience(0);
                    skill.addExperience(696_420_969);
                });
                break;
            }

            case 'attackrange': {
                log.info(this.player.attackRange);
                return;
            }

            case 'resetregions': {
                log.info('Resetting regions...');

                this.player.regionsLoaded = [];
                this.player.updateRegion();

                return;
            }

            case 'clear': {
                this.player.inventory.forEachSlot((slot) => {
                    this.player.inventory.remove(slot.index, slot.count);
                });

                break;
            }

            case 'timeout': {
                this.player.connection.reject('timeout');

                break;
            }

            case 'togglepvp': {
                this.entities.forEachPlayer((player: Player) => {
                    player.updatePVP(true);
                });

                break;
            }

            case 'ms': {
                let movementSpeed = parseInt(blocks.shift()!);

                if (!movementSpeed) {
                    this.player.notify('没有指定移动速度。');
                    return;
                }

                if (isNaN(movementSpeed)) {
                    this.player.notify('移动速度无效。');
                    return;
                }

                if (movementSpeed > 10_000) movementSpeed = 2000;

                if (movementSpeed < 75)
                    // Just to not break stuff.
                    movementSpeed = 75;

                this.player.overrideMovementSpeed = movementSpeed;

                break;
            }

            case 'popup': {
                this.player.popup('发现新任务！', '@blue@发现@darkblue@了一个@green@新@red@任务！');

                break;
            }

            case 'undostage': {
                key = blocks.shift()!;

                if (!key) return this.player.notify('没有指定任务。');

                let quest = this.player.quests.get(key);

                if (!quest) return this.player.notify('找不到任务。');

                quest.setStage(quest.getStage() - 1);

                break;
            }

            case 'resetquests': {
                this.player.quests.forEachQuest((quest: Quest) => {
                    quest.setStage(0, undefined, true, true);
                });
                break;
            }

            case 'resetquest': {
                key = blocks.shift()!;

                if (!key) return this.player.notify('没有指定任务。');

                let quest = this.player.quests.get(key);

                quest.setStage(0, undefined, true, true);
                break;
            }

            case 'resetachievements': {
                this.player.achievements.forEachAchievement((achievement) =>
                    achievement.setStage(0)
                );

                this.player.updateRegion();

                break;
            }

            case 'movenpc': {
                instance = blocks.shift()!;
                x = parseInt(blocks.shift()!);
                y = parseInt(blocks.shift()!);

                if (!instance)
                    return this.player.notify(`命令格式不对，应为 /movenpc instance x y`);

                entity = this.entities.get(instance) as Character;

                if (!entity) return this.player.notify(`找不到目标。`);

                if (entity.isMob()) entity.setPosition(x, y);

                break;
            }

            case 'nvn': {
                // NPC vs NPC (specify two instances)
                instance = blocks.shift()!;
                target = blocks.shift()!;

                if (!instance || !target)
                    return this.player.notify(`命令格式不对，应为 /nvn instance target`);

                entity = this.entities.get(instance) as Character;
                targetEntity = this.entities.get(target) as Character;

                if (!entity || !targetEntity) return this.player.notify(`找不到指定的目标。`);

                entity.combat.attack(targetEntity);

                this.player.notify(`${entity.name} 正在攻击 ${targetEntity.name}`);

                break;
            }

            case 'kill': {
                username = blocks.join(' ');

                if (!username)
                    return this.player.notify(`命令格式不对，应为 /kill username/instance`);

                player = this.world.getPlayerByName(username);

                if (player) player.hit(player.hitPoints.getHitPoints());

                targetEntity = this.entities.get(username) as Character;

                if (targetEntity) targetEntity.hit(targetEntity.hitPoints.getHitPoints());

                break;
            }

            case 'finishquest': {
                questKey = blocks.shift()!;

                if (!questKey)
                    return this.player.notify(`命令格式不对，应为 /finishquest questKey`);

                quest = this.player.quests.get(questKey);

                if (quest) quest.setStage(9999);
                else this.player.notify(`找不到代号为 ${questKey} 的任务。`);

                break;
            }

            case 'finishachievement': {
                achievementKey = blocks.shift()!;

                if (!achievementKey)
                    return this.player.notify(
                        `命令格式不对，应为 /finishachievement achievementKey`
                    );

                achievement = this.player.achievements.get(achievementKey);

                if (achievement) achievement.finish();
                else this.player.notify(`找不到代号为 ${achievementKey} 的成就。`);

                break;
            }

            case 'finishachievements': {
                return this.player.achievements.forEachAchievement((achievement) =>
                    achievement.finish()
                );
            }

            case 'poison': {
                instance = blocks.shift()!;

                if (instance) {
                    log.debug('Poisoning entity...');

                    entity = this.entities.get(instance) as Character;

                    if (!entity) return this.player.notify(`找不到编号为 ${instance} 的目标。`);

                    if (!entity.isMob() && !entity.isPlayer())
                        this.player.notify('这个目标不能中毒。');

                    if (entity.poison) {
                        entity.setPoison();
                        this.player.notify('目标的毒已解除。');
                    } else {
                        entity.setPoison(0);
                        this.player.notify('目标中毒了。');
                    }
                } else {
                    log.debug('Poisoning player.');

                    if (this.player.poison) {
                        this.player.setPoison();
                        this.player.notify('你的毒解了！');
                    } else {
                        this.player.setPoison(0); // 0 === Modules.PoisonType.Venom
                        this.player.notify('你中毒了！');
                    }
                }

                break;
            }

            case 'poisonarea': {
                region = this.world.map.regions.get(this.player.region);

                if (!region) this.player.notify('找不到所在区域，出错了。');

                this.player.notify(`区域内的所有目标都会中毒。`);

                region.forEachEntity((entity: Entity) => {
                    if (!entity.isMob() && !entity.isPlayer()) return;

                    (entity as Character).setPoison(0);
                });

                break;
            }

            case 'roam': {
                region = this.world.map.regions.get(this.player.region);

                if (!region) this.player.notify('找不到所在区域，出错了。');

                this.player.notify(`区域内的所有怪物开始游走！`);

                region.forEachEntity((entity: Entity) => {
                    if (!entity.isMob()) return;

                    entity.roamingCallback?.();
                });

                break;
            }

            case 'talk': {
                instance = blocks.shift()!;

                if (!instance) return this.player.notify(`命令格式不对，应为 /talk instance`);

                targetEntity = this.entities.get(instance) as Character;

                if (!targetEntity) return this.player.notify(`找不到编号为 ${instance} 的目标。`);

                (targetEntity as Mob).talkCallback?.('这是一条测试对话。');

                break;
            }

            case 'distance': {
                x = parseInt(blocks.shift()!);
                y = parseInt(blocks.shift()!);

                if (!x || !y) return this.player.notify(`命令格式不对，应为 /distance x y`);

                this.player.notify(`距离 ${Utils.getDistance(this.player.x, this.player.y, x, y)}`);

                break;
            }

            case 'nuke': {
                let all = !!blocks.shift();

                region = this.world.map.regions.get(this.player.region);

                region.forEachEntity((entity: Entity) => {
                    if (!(entity instanceof Character)) return;
                    if (entity.instance === this.player.instance) return;

                    if (!all && entity.isPlayer()) return;

                    entity.deathCallback?.(this.player);
                });

                this.player.notify('恭喜，你把所有人都杀了，满意了吗？');

                break;
            }

            case 'noclip': {
                this.player.noclip = !this.player.noclip;

                this.player.notify(`穿墙 ${this.player.noclip ? '开' : '关'}`);
                break;
            }

            case 'addability': {
                key = blocks.shift()!;

                if (!key) return this.player.notify(`命令格式不对，应为 /addability key`);

                this.player.abilities.add(key, 1);
                break;
            }

            case 'setability': {
                key = blocks.shift()!;
                x = parseInt(blocks.shift()!);

                if (!key || !x)
                    return this.player.notify(`命令格式不对，应为 /setability key level`);

                this.player.abilities.setLevel(key, x);

                break;
            }

            case 'setquickslot': {
                key = blocks.shift()!;
                x = parseInt(blocks.shift()!);

                if (!key || isNaN(x))
                    return this.player.notify(`命令格式不对，应为 /setquickslot key quickslot`);

                this.player.abilities.setQuickSlot(key, x);
                break;
            }

            case 'resetabilities': {
                return this.player.abilities.reset();
            }

            case 'store': {
                key = blocks.shift()!;

                if (!key) return this.player.notify(`命令格式不对，应为 /store key`);

                this.player.send(
                    new StorePacket(Opcodes.Store.Open, this.world.stores.serialize(key))
                );

                this.player.storeOpen = key;

                break;
            }

            case 'aoe': {
                this.player.hit(600, this.player, 2);
                break;
            }

            case 'bank': {
                this.player.canAccessContainer = true;

                this.player.send(new NPCPacket(Opcodes.NPC.Bank, this.player.bank.serialize()));
                break;
            }

            case 'openbank': {
                let username = blocks.shift()!;

                if (!username) return this.player.notify(`命令格式不对，应为 /openbank username`);

                let player = this.world.getPlayerByName(username);

                if (!player) return this.player.notify(`找不到玩家 ${username}。`);

                this.player.send(new NPCPacket(Opcodes.NPC.Bank, player.bank.serialize()));

                break;
            }

            case 'setrank': {
                if (this.player.isHollowAdmin()) return;

                let rankText = blocks.shift()!;

                username = blocks.join(' ');

                if (!username || !rankText)
                    return this.player.notify(`命令格式不对，应为 /setrank username rank`);

                player = this.world.getPlayerByName(username);

                if (!player)
                    return this.world.database.setRank(
                        username,
                        Modules.Ranks[rankText as keyof typeof Modules.Ranks]
                    );

                let rank = Modules.Ranks[rankText as keyof typeof Modules.Ranks];

                if (isNaN(rank)) return this.player.notify(`头衔无效，${rankText}`);

                player.setRank(rank);
                player.sync();

                break;
            }

            case 'setpet': {
                let key = blocks.shift()!;

                if (!key) return this.player.notify(`命令格式不对，应为 /setpet key`);

                this.player.setPet(key);

                break;
            }

            case 'opencrafting': {
                return this.world.crafting.open(this.player, Modules.Skills.Crafting);
            }

            case 'openalchemy': {
                return this.world.crafting.open(this.player, Modules.Skills.Alchemy);
            }

            case 'opencooking': {
                return this.world.crafting.open(this.player, Modules.Skills.Cooking);
            }

            case 'opensmithing': {
                return this.world.crafting.open(this.player, Modules.Skills.Smithing);
            }

            case 'opensmelting': {
                return this.world.crafting.open(this.player, Modules.Skills.Smelting);
            }

            case 'lootbag': {
                let items: Item[] = [
                    new Item('oldonesblade', -1, -1, false, 1),
                    new Item('froghelm', -1, -1, false, 1),
                    new Item('gold', -1, -1, false, 1500)
                ];

                this.world.entities.spawnLootBag(
                    this.player.x,
                    this.player.y,
                    this.player.username,
                    items
                );
                break;
            }

            case 'ipban': {
                let username = blocks.join(' ').toLowerCase();

                if (!username) return log.info(`命令格式不对，应为 /${command} <username>`);

                let player = this.world.getPlayerByName(username);

                if (!player) return log.info(`Could not find player by name: ${username}.`);

                this.player.database.setIpBan(player.connection.address, command === 'ipban');

                this.player.notify(`玩家 ${player.username} 的 IP 已被封禁。`);

                // Kick all players with the same IP.
                for (let p of this.entities.getPlayersByIp(player.connection.address))
                    p.connection.reject('banned');

                break;
            }

            case 'countdown': {
                let time = parseInt(blocks.shift()!);

                if (!time) return this.player.notify(`命令格式不对，应为 /countdown time`);

                this.player.countdown(time);

                break;
            }

            case 'find': {
                let npc = this.world.entities.getNPCByKey(blocks.join(' '));

                this.player.notify(
                    npc ? `找到 NPC ${npc.name}，坐标 ${npc.x}, ${npc.y}` : `找不到 NPC。`
                );

                break;
            }

            case 'testitems': {
                this.player.bank.empty();

                // Add 100 of each item into the bank.
                for (let key in Items) this.player.bank.add(new Item(key, -1, -1, false, 100));

                break;
            }

            case 'collision': {
                let x = parseInt(blocks.shift()!) || this.player.x,
                    y = parseInt(blocks.shift()!) || this.player.y;

                if (!x || !y) return this.player.notify(`命令格式不对，应为 /collision x y`);

                let index = this.world.map.coordToIndex(x, y);

                this.player.notify(`${this.world.map.isColliding(x, y)} - index: ${index}`);

                log.debug(`Data: ${this.world.map.tiles.get(index).data}`);

                break;
            }

            case 'hide': {
                this.player.visible = !this.player.visible;

                if (this.player.visible) {
                    this.player.notify(`你现在可见了。`);

                    this.player.sendToRegions(new SpawnPacket(this.player), true);
                } else {
                    this.player.notify(`你现在隐身了。`);

                    this.player.sendToRegions(
                        new DespawnPacket({ instance: this.player.instance }),
                        true
                    );
                }

                break;
            }

            case 'tp': {
                let key = blocks.shift()!;

                switch (key) {
                    case 'home': {
                        return this.player.teleport(191, 166, true, false, true);
                    }

                    case 'underwater': {
                        return this.player.teleport(119, 290, true, false, true);
                    }

                    case 'underwatervolcano': {
                        return this.player.teleport(194, 427, true, false, true);
                    }

                    case 'kok': {
                        return this.player.teleport(290, 357, true, false, true);
                    }

                    case 'mountain': {
                        return this.player.teleport(440, 312, true, false, true);
                    }

                    case 'santa': {
                        return this.player.teleport(526, 256, true, false, true);
                    }

                    case 'ice': {
                        return this.player.teleport(608, 332, true, false, true);
                    }

                    case 'pink': {
                        return this.player.teleport(685, 433, true, false, true);
                    }

                    case 'hell': {
                        return this.player.teleport(1112, 787, true, false, true);
                    }

                    case 'sewer': {
                        return this.player.teleport(1117, 709, true, false, true);
                    }

                    case 'shroom': {
                        return this.player.teleport(992, 631, true, false, true);
                    }

                    case 'skeletonking': {
                        return this.player.teleport(120, 794, true, false, true);
                    }

                    case 'ogrelord': {
                        return this.player.teleport(342, 166, true, false, true);
                    }

                    case 'queenant': {
                        return this.player.teleport(591, 820, true, false, true);
                    }

                    case 'forestdragon': {
                        return this.player.teleport(457, 807, true, false, true);
                    }

                    case 'crystalcave': {
                        return this.player.teleport(886, 622, true, false, true);
                    }

                    case 'piratecaptain': {
                        return this.player.teleport(930, 752, true, false, true);
                    }
                }

                break;
            }

            case 'toggle': {
                let key = blocks.shift()!,
                    effect: Modules.Effects = Modules.Effects.None;

                switch (key) {
                    case 'cold':
                    case 'freeze':
                    case 'freezing': {
                        if (this.player.status.has(Modules.Effects.Freezing))
                            return this.player.status.remove(Modules.Effects.Freezing);

                        effect = Modules.Effects.Freezing;
                        break;
                    }

                    case 'fire':
                    case 'burn':
                    case 'burning': {
                        if (this.player.status.has(Modules.Effects.Burning))
                            return this.player.status.remove(Modules.Effects.Burning);

                        effect = Modules.Effects.Burning;
                        break;
                    }

                    case 'terror': {
                        if (this.player.status.has(Modules.Effects.TerrorStatus))
                            return this.player.status.remove(Modules.Effects.TerrorStatus);

                        effect = Modules.Effects.TerrorStatus;
                        break;
                    }

                    case 'stun': {
                        if (this.player.status.has(Modules.Effects.Stun))
                            return this.player.status.remove(Modules.Effects.Stun);

                        effect = Modules.Effects.Stun;
                        break;
                    }

                    case 'hide': {
                        return this.player.send(new CommandPacket({ command: 'hide' }));
                    }

                    default: {
                        return this.player.status.clear();
                    }
                }

                return this.player.status.addWithTimeout(effect, 60_000);
            }
        }
    }
}
