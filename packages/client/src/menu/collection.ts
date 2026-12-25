import Menu from './menu';

import Util from '../utils/util';

import { BestiaryStage } from '@kaetram/common/util/bestiary';
import { Modules, Opcodes, Packets } from '@kaetram/common/network';

import type Game from '../game';
import type { ResearchTask } from '@kaetram/common/util/bestiary';
import type {
    CollectionDrop,
    CollectionEntry,
    CollectionMonster,
    CollectionPacketData
} from '@kaetram/common/network/impl/collection';

type Tab = 'monsters' | 'items' | 'statistics';

const stages = ['见过', '知属性', '知掉落', '知概率'],
    defences = { crush: '碾压', slash: '劈砍', stab: '穿刺', archery: '弓箭', magic: '魔法' };

/**
 * The record book of the player: every monster they've come across, every item
 * they have ever owned, and what else they've been doing.
 */

export default class Collection extends Menu {
    public override identifier: number = Modules.Interfaces.Collection;

    private tabs: NodeListOf<HTMLElement> = document.querySelectorAll('#collection-tabs > button')!;
    private summary: HTMLElement = document.querySelector('#collection-summary')!;
    private list: HTMLUListElement = document.querySelector('#collection-list')!;
    private details: HTMLElement = document.querySelector('#collection-details')!;

    private tab: Tab = 'monsters';
    private selected = ''; // Key of the monster that the details are about.

    private info: CollectionPacketData = {};

    public constructor(private game: Game) {
        super('#collection', '#close-collection', '#collection-button');

        for (let tab of this.tabs)
            tab.addEventListener('click', () => {
                this.tab = tab.dataset.tab as Tab;

                this.update();
            });
    }

    /**
     * Asks for the latest records whenever the menu is opened.
     */

    public override show(): void {
        super.show();

        this.game.socket.send(Packets.Collection, { opcode: Opcodes.Collection.List });
    }

    /**
     * Handles what the server sends about the player's records.
     * @param opcode Whether we've received the overview or the details of a monster.
     * @param info Contains the overview or the details.
     */

    public handle(opcode: Opcodes.Collection, info: CollectionPacketData): void {
        switch (opcode) {
            case Opcodes.Collection.List: {
                this.info = info;

                this.update();

                // Whatever the player was looking at may have changed as well.
                if (this.selected) this.select(this.selected);

                break;
            }

            case Opcodes.Collection.Entry: {
                if (this.tab === 'monsters') this.showEntry(info.entry!);

                break;
            }
        }
    }

    /**
     * Displays the contents of the current tab.
     */

    private update(): void {
        for (let tab of this.tabs) tab.classList.toggle('active', tab.dataset.tab === this.tab);

        this.list.innerHTML = '';
        this.details.innerHTML = '';

        switch (this.tab) {
            case 'monsters': {
                return this.showMonsters();
            }

            case 'items': {
                return this.showItems();
            }

            case 'statistics': {
                return this.showStatistics();
            }
        }
    }

    private showMonsters(): void {
        let { monsters = [] } = this.info,
            known = monsters.filter(({ name }) => name),
            complete = monsters.filter(({ complete }) => complete);

        this.summary.textContent = `见过 ${known.length}/${monsters.length} 种，集齐 ${complete.length} 种`;

        for (let monster of monsters) this.list.append(this.createMonster(monster));

        this.addText('p', '点左边的怪物看详细记录。');
        this.addText('p', '查看、击败或者被怪物打倒一次，它就会记进图鉴。');
        this.addText(
            'p',
            '每种怪物有几项研究，完成得越多，图鉴写得越详细。每一阶段可以留一项不做。'
        );
    }

    private showItems(): void {
        let { items = [], itemCount = 0 } = this.info;

        this.summary.textContent = `拥有过 ${items.length}/${itemCount} 种物品`;

        // The latest ones come first.
        for (let { key, name, time } of [...items].sort((a, b) => b.time - a.time)) {
            let date = document.createElement('small');

            date.textContent = new Date(time * 1000).toLocaleDateString('zh-CN');

            this.list.append(this.createRow(this.createItemPicture(key), name, date));
        }

        this.addText('p', '只要拿到过一次，物品就会记在这里，后来卖掉、用掉也不会消失。');
        this.addText('p', '日期是第一次拿到它的那天。');
    }

    private showStatistics(): void {
        let { statistics } = this.info;

        if (!statistics) return;

        let hours = Math.floor(statistics.timePlayed / 3_600_000),
            minutes = Math.floor(statistics.timePlayed / 60_000) % 60,
            rows: [string, string | number][] = [
                ['击败怪物', statistics.mobKills],
                ['查看过的怪物', statistics.examined],
                ['击败玩家', statistics.pvpKills],
                ['被玩家击败', statistics.pvpDeaths],
                ['走过的步数', statistics.steps],
                ['登录次数', statistics.logins],
                ['游戏时间', `${hours} 小时 ${minutes} 分钟`]
            ];

        this.summary.textContent = '你的冒险记录';

        for (let skill in statistics.resources)
            rows.push([`${this.getSkillName(skill)}收获`, statistics.resources[skill]]);

        for (let [name, value] of rows) {
            let amount = document.createElement('small');

            amount.textContent = value.toString();

            this.list.append(this.createRow(undefined, name, amount));
        }
    }

    /**
     * Displays everything that the player knows about a monster.
     * @param entry The details that the server has sent us.
     */

    private showEntry(entry: CollectionEntry): void {
        let {
            key,
            name,
            description,
            difficulty,
            kills,
            record,
            stage,
            weakest,
            strongest,
            tasks,
            drops,
            others,
            tables
        } = entry;

        this.selected = key;
        this.details.innerHTML = '';

        for (let element of this.list.children)
            element.classList.toggle('active', (element as HTMLElement).dataset.key === key);

        this.details.append(this.createMonsterPicture(key));

        this.addText('h2', name);
        this.addText('small', `${difficulty} · ${stages[stage]}`);

        if (description) this.addText('p', description);

        this.addText('h3', '交手记录');
        this.addText('p', `击败 ${kills} 次，被它打倒 ${record.deaths} 次`);
        this.addText('p', `打出 ${record.dealt} 伤害，挨了 ${record.taken} 伤害`);

        if (record.fastest) this.addText('p', `最快 ${this.getSeconds(record.fastest)} 秒击败`);
        if (record.bestStreak) this.addText('p', `最多连胜 ${record.bestStreak} 次`);

        // All of the defences can be the same, there's nothing to say about them then.
        if (weakest !== strongest)
            this.addText('p', `怕${defences[weakest]}，最能扛${defences[strongest]}`);

        if (stage >= BestiaryStage.Stats) {
            let { level, hitPoints, attackRange, aggressive, effects, defenseStats } = entry;

            this.addText('h3', '属性');
            this.addText('p', `${level} 级，${hitPoints} 生命，攻击距离 ${attackRange} 格`);
            this.addText('p', aggressive ? '会主动攻击' : '不会主动攻击');

            if (effects!.length > 0) this.addText('p', `攻击可能造成${effects!.join('、')}`);

            this.addText(
                'p',
                `防御：${Object.entries(defenseStats!)
                    .map(([type, value]) => `${defences[type as keyof typeof defences]} ${value}`)
                    .join('，')}`
            );
        }

        if (drops) {
            this.addText('h3', '专属掉落');

            if (drops.length === 0) this.addText('p', '没有专属掉落。');

            for (let drop of drops) this.details.append(this.createDrop(drop));
        }

        if (others.length > 0) {
            this.addText('h3', drops ? '其他掉落' : '掉落过');

            for (let drop of others) this.details.append(this.createDrop(drop));
        }

        if (tables && tables.length > 0) this.addText('p', `还可能掉：${tables.join('、')}`);

        if (tasks.length === 0) return;

        this.addText('h3', `研究到“${stages[stage + 1]}”还要`);

        for (let task of tasks) {
            let element = this.addText('p', this.getTaskText(task));

            element.classList.toggle('done', task.done);
        }

        this.addText('small', tasks.length > 1 ? '可以留一项不做。' : '');
    }

    /**
     * Asks the server for the details of a monster.
     * @param key The key of the monster.
     */

    private select(key: string): void {
        this.game.socket.send(Packets.Collection, { opcode: Opcodes.Collection.Entry, key });
    }

    private createMonster({ key, name, kills, stage, complete }: CollectionMonster): HTMLElement {
        let status = document.createElement('small');

        // The player has to find out what's behind it.
        if (!name) {
            let element = this.createRow(undefined, '？？？', status);

            element.classList.add('locked');

            return element;
        }

        status.textContent = `×${kills} · ${complete ? '集齐' : stages[stage]}`;

        let element = this.createRow(undefined, name, status);

        element.dataset.key = key;
        element.addEventListener('click', () => this.select(key));

        return element;
    }

    private createDrop({ key, name, count, chance }: CollectionDrop): HTMLElement {
        let status = document.createElement('small'),
            // Rare drops need more decimals than the others.
            rate = chance === undefined ? '' : ` · ${parseFloat(chance.toPrecision(2))}%`;

        status.textContent = `×${count}${rate}`;

        let element = this.createRow(this.createItemPicture(key), name, status);

        element.classList.toggle('locked', count === 0);

        return element;
    }

    private createRow(
        image: HTMLElement | undefined,
        name: string,
        status: HTMLElement
    ): HTMLElement {
        let element = document.createElement('li'),
            title = document.createElement('p');

        element.classList.add('slice-list-item');

        title.classList.add('divinity-text-container');
        title.textContent = name;

        if (image) element.append(image);

        element.append(title, status);

        return element;
    }

    private createItemPicture(key: string): HTMLElement {
        let image = document.createElement('div');

        image.classList.add('divinity-image');
        image.style.backgroundImage = Util.getImageURL(key);

        return image;
    }

    /**
     * Shows a single frame of the monster while it's standing around.
     * @param key The key of the monster.
     * @returns An element that is as large as the monster.
     */

    private createMonsterPicture(key: string): HTMLElement {
        let image = document.createElement('div'),
            sprite = this.game.sprites.get(`mobs/${key}`);

        image.classList.add('collection-picture');

        // The monster may not have a picture.
        if (!sprite) return image;

        let animations = sprite.data.animations || Util.getDefaultAnimations('mobs'),
            { row } = animations.idle_down || Object.values(animations)[0];

        image.style.width = `${sprite.width}px`;
        image.style.height = `${sprite.height}px`;
        image.style.backgroundImage = `url('/img/sprites/mobs/${key}.png')`;
        image.style.backgroundPosition = `0 -${row * sprite.height}px`;

        return image;
    }

    private addText(tag: string, text: string): HTMLElement {
        let element = document.createElement(tag);

        element.textContent = text;

        this.details.append(element);

        return element;
    }

    private getTaskText({ type, progress, target }: ResearchTask): string {
        let status = `${Math.min(progress, target)}/${target}`;

        switch (type) {
            case 'kills': {
                return `击败它 ${status} 次`;
            }

            case 'styles': {
                return `用 ${status} 种方式打中它（近战、弓箭、魔法）`;
            }

            case 'taken': {
                return `挨它的伤害 ${status}`;
            }

            case 'drops': {
                return `拿到它的专属掉落 ${status} 种`;
            }

            case 'streak': {
                return `连胜 ${status} 次，中途不被它打倒`;
            }

            case 'swift': {
                let best = progress ? `，目前最快 ${this.getSeconds(progress)} 秒` : '';

                return `从第一下算起 ${target / 1000} 秒内击败它${best}`;
            }
        }
    }

    private getSeconds(time: number): string {
        return (time / 1000).toFixed(1);
    }

    /**
     * The statistics use the English name of the skill.
     */

    private getSkillName(key: string): string {
        let skill = Object.entries(Modules.Skills).find(
            ([name]) => name.toLowerCase() === key
        )?.[1] as Modules.Skills | undefined;

        return skill === undefined ? key : Modules.SkillNames[skill];
    }
}
