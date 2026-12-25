import '../src/game/world';

import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { describe, it, mock } from 'node:test';

import Player from '../src/game/entity/character/player/player';
import Quests from '../src/game/entity/character/player/quests';
import Inventory from '../src/game/entity/character/player/containers/impl/inventory';
import Item from '../src/game/entity/objects/item';
import NPC from '../src/game/entity/npc/npc';
import Mob from '../src/game/entity/character/mob/mob';
import QuestIndex from '../src/game/entity/character/player/quest/impl';
import Map from '../src/game/map/map';
import crafting from '../data/crafting';
import characters from '../data/characters.json';
import items from '../data/items.json';
import mobs from '../data/mobs.json';
import npcs from '../data/npcs.json';
import stores from '../data/stores.json';
import sprites from '../../client/data/sprites.json';

import { Modules } from '@kaetram/common/network';

import type World from '../src/game/world';
import type { MobData } from '@kaetram/common/types/mob';
import type { QuestItem, RawQuest } from '@kaetram/common/network/impl/quest';

// The tests run from the directory of the server.
const directory = path.resolve('data/quests'),
    images = path.resolve('../client/public/img/sprites'),
    ids = new Set(sprites.map(({ id }) => id)),
    added = [
        'anvilsapprentice',
        'cheese',
        'fishermansfeast',
        'culinarymysteries',
        'bowmastersrequest',
        'coralcrisis',
        'thenotsogreatpotato',
        'gnomemoreproblems'
    ];

function read(key: string): RawQuest {
    return JSON.parse(fs.readFileSync(path.join(directory, `${key}.json`), 'utf8'));
}

/**
 * Creates a player that only exists as much as quests require them to.
 * @param finished Keys of the quests that the player has already finished.
 */

function create(finished: string[] = []) {
    let popups: string[] = [],
        messages: string[] = [],
        experience: { [skill: string]: number } = {},
        modes = new Set<Modules.GameModes>(),
        player = Object.create(Player.prototype) as Player,
        inventory = new Inventory(Modules.Constants.INVENTORY_SIZE);

    Object.assign(player, {
        inventory,
        talkIndex: 0,
        npcTalk: '',
        skills: {
            stop: mock.fn(),
            get: (type: Modules.Skills) => ({
                level: 50,
                combat: type === Modules.Skills.Strength,
                addExperience: (amount: number) => (experience[Modules.Skills[type]] = amount)
            })
        },
        hasMode: (mode: Modules.GameModes) => modes.has(mode),
        notify: (message: string) => messages.push(message),
        popup: (title: string, text: string) => popups.push(text),
        pointer: mock.fn(),
        send: mock.fn(),
        updateEntities: mock.fn(),
        updateRegion: mock.fn(),
        save: mock.fn(),
        achievements: { get: mock.fn() },
        world: { guilds: { contribute: mock.fn() } }
    });

    player.quests = new Quests(player);

    for (let key of finished) player.quests.get(key).skip();

    return { player, inventory, popups, messages, experience, modes };
}

/** Goes through everything that the NPC has to say. */
function talk(player: Player, key: string): string[] {
    let npc = new NPC(key, 0, 0),
        said: string[] = [];

    npc.talk = (player: Player, dialogue: string[] = []) => {
        if (player.talkIndex < dialogue.length) said.push(dialogue[player.talkIndex++]);
        else player.talkIndex = 0;
    };

    player.talkIndex = 0;

    do {
        let quest = player.quests.getQuestFromNPC(npc);

        if (!quest) break;

        quest.talkCallback?.(npc, player);
        // The player accepts whatever they are asked for.
        quest.handlePrompt();
    } while (player.talkIndex > 0);

    return said;
}

function kill(player: Player, key: string): void {
    for (let quest of player.quests.getQuestsFromMob({ key } as Mob))
        quest.killCallback?.({ key } as Mob);
}

function count(inventory: Inventory, { key, count = 1 }: { key: string; count?: number }): void {
    let { stackable } = items[key as keyof typeof items] as { stackable?: boolean };

    if (stackable) inventory.add(new Item(key, -1, -1, false, count));
    else for (let i = 0; i < count; i++) inventory.add(new Item(key, -1, -1, false, 1));
}

describe('quest data', () => {
    for (let key of Object.keys(QuestIndex)) {
        let { stages, questRequirements = [], skillRequirements = {} } = read(key);

        it(`${key} only refers to things that exist`, () => {
            for (let quest of questRequirements) assert.ok(quest in QuestIndex, quest);
            for (let skill of Object.keys(skillRequirements))
                assert.ok(
                    Object.keys(Modules.Skills).some((name) => name.toLowerCase() === skill),
                    skill
                );

            for (let stage of Object.values(stages)) {
                if (stage.npc) assert.ok(stage.npc in npcs, stage.npc);

                for (let mob of stage.mob || []) assert.ok(mob in mobs, mob);

                let used: QuestItem[] = [
                    ...(stage.itemRequirements || []),
                    ...(stage.itemRewards || [])
                ];

                for (let { key, anyOf = [] } of used)
                    for (let item of [key, ...anyOf]) assert.ok(item in items, item);
            }
        });
    }

    it('says something at every step of the new quests', () => {
        for (let key of added) {
            let { stages } = read(key),
                met = new Set<string>();

            for (let [index, stage] of Object.entries(stages)) {
                if (stage.task !== 'talk') continue;

                let required = !!stage.itemRequirements,
                    lines = required ? stage.hasItemText : stage.text;

                assert.ok(lines?.length, `${key} ${index}`);
                assert.ok(stage.completedText?.length, `${key} ${index}`);

                // Without the items it's the completed text of the last visit that tells the player what to bring.
                if (required) assert.ok(met.has(stage.npc!), `${key} ${index}`);

                met.add(stage.npc!);
            }
        }
    });
});

describe('quest drops', () => {
    it('only consist of items that exist', () => {
        for (let [key, { drops = [] }] of Object.entries(mobs as { [key: string]: MobData }))
            for (let drop of drops) assert.ok(drop.key in items, `${key} ${drop.key}`);
    });

    it('leaves what a quest asks for every time, but only during the quest', () => {
        let { player } = create(),
            quest = player.quests.get('codersglitch2'),
            mob = new Mob(
                {
                    map: { getPlateauLevel: () => 0 },
                    getDropProbability: () => Modules.Constants.DROP_PROBABILITY
                } as unknown as World,
                'queenant',
                0,
                0
            ),
            amount = (): number => {
                let found = 0;

                for (let i = 0; i < 200; i++)
                    for (let { key } of mob.getDrops(player))
                        if (key === 'queenanttalisman') found++;

                return found;
            };

        assert.equal(amount(), 0);
        quest.setStage(2, 0, false);
        assert.equal(amount(), 200);
        quest.skip();
        assert.equal(amount(), 0);

        mob.stop();
    });
});

describe('characters of the new quests', () => {
    let map = new Map({} as World),
        taken: string[] = [];

    map.forEachEntity(({ x, y }, key) => {
        if (!(key in characters)) taken.push(`${x}-${y}`);
    });

    for (let [key, { x, y }] of Object.entries(characters))
        it(`${key} has a name, a picture and a free place`, () => {
            assert.ok(key in npcs);
            assert.ok(ids.has(`npcs/${key}`));
            assert.ok(fs.existsSync(path.join(images, `npcs/${key}.png`)));
            assert.ok(!map.isColliding(x, y));
            assert.ok(!taken.includes(`${x}-${y}`));
        });

    it('has a picture for every item that comes with the quests', () => {
        let used = new Set(stores.cheesestore.items.map(({ key }) => key));

        for (let key of added)
            for (let { itemRequirements = [], itemRewards = [] } of Object.values(read(key).stages))
                for (let item of [...itemRequirements, ...itemRewards]) used.add(item.key);

        for (let key of used) {
            assert.ok(key in items, key);
            assert.ok(ids.has(`items/${key}`), key);
            assert.ok(fs.existsSync(path.join(images, `items/${key}.png`)), key);
        }

        for (let key of ['frostbow', 'cheesesword', 'cheesestaff'])
            assert.ok(ids.has(`player/weapon/${key}`), key);
        for (let key of ['mummyhelmet', 'yellowgnomehat', 'mouseearsred'])
            assert.ok(ids.has(`player/helmet/${key}`), key);

        assert.ok(ids.has('pets/cheeserat'));
    });
});

describe('recipes', () => {
    it('only consist of items that exist', () => {
        for (let recipes of Object.values(crafting))
            for (let [key, { requirements }] of Object.entries(recipes))
                for (let item of [key, ...requirements.map(({ key }) => key)])
                    assert.ok(item in items, `${key} ${item}`);
    });
});

describe('quests', () => {
    for (let key of [...added, 'sorcery', 'anvilsechoes', 'codersglitch', 'codersglitch2'])
        it(`${key} can be finished`, () => {
            let { stages, questRequirements } = read(key),
                { player, inventory, popups } = create(questRequirements),
                quest = player.quests.get(key),
                list = Object.values(stages);

            for (let [index, stage] of list.entries()) {
                assert.equal(quest.serialize().stage, index);

                if (stage.task === 'kill') {
                    for (let i = 0; i < (stage.mobCountRequirement || 1); i++) {
                        kill(player, 'goblin');
                        kill(player, stage.mob![i % stage.mob!.length]);
                    }

                    continue;
                }

                // Coming back without the items doesn't get them any further.
                if (stage.itemRequirements) {
                    let missing = stage.itemRequirements.filter(
                        ({ key, count }) => !inventory.hasItem(key, count)
                    );

                    if (missing.length > 0) {
                        assert.ok(talk(player, stage.npc!)[0]?.length > 1);
                        assert.equal(quest.serialize().stage, index);
                    }

                    for (let item of missing) count(inventory, item);
                }

                assert.deepEqual(talk(player, stage.npc!), stage.hasItemText || stage.text);

                for (let { key, count = 1, keep } of stage.itemRequirements || []) {
                    if (!keep) continue;

                    assert.ok(inventory.hasItem(key, count));

                    // The player goes on to use them, there would be no space for the rest otherwise.
                    if (index < list.length - 1) inventory.removeItem(key, count);
                }
            }

            assert.ok(quest.isFinished());
            if (list.at(-1)!.popup) assert.equal(popups.length, 1);

            for (let { key, count } of list.at(-1)!.itemRewards || [])
                assert.ok(inventory.hasItem(key, count), key);
        });

    it('takes whichever mushroom the player brings', () => {
        let { player, inventory } = create(),
            quest = player.quests.get('culinarymysteries');

        talk(player, 'chefgustavo');
        count(inventory, { key: 'mushroom4' });
        count(inventory, { key: 'tomato' });
        talk(player, 'chefgustavo');

        assert.equal(quest.serialize().stage, 2);
        assert.ok(!inventory.hasItem('mushroom4'));
        assert.ok(inventory.hasItem('tomato'));
    });
});

describe('characters that are part of several quests', () => {
    it('talks about the quest that the player is on', () => {
        let { player } = create(['seaactivities', 'herbalistdesperation']),
            shepherd = new NPC('shepherdboy', 0, 0),
            potato = player.quests.get('thenotsogreatpotato');

        // Nobody has sent the player to the boy.
        assert.equal(player.quests.getQuestFromNPC(shepherd), undefined);

        potato.setStage(5, 0, false);

        assert.equal(player.quests.getQuestFromNPC(shepherd), potato);

        // He is needed for both, one after the other.
        player.quests.get('royalpet').setStage(1, 0, false);

        assert.ok(player.quests.getQuestFromNPC(shepherd)!.isCurrentNPC('shepherdboy'));

        player.quests.get('royalpet').setStage(2, 0, false);

        assert.equal(player.quests.getQuestFromNPC(shepherd), potato);
    });

    it('leaves the store alone once the quest is over', () => {
        let { player } = create(),
            cheese = new NPC('mrcheese', 0, 0);

        assert.equal(player.quests.getQuestFromNPC(cheese), player.quests.get('cheese'));

        player.quests.get('cheese').skip();

        assert.equal(player.quests.getQuestFromNPC(cheese), undefined);
        assert.equal(cheese.store, 'cheesestore');
    });
});

describe('experience lamps', () => {
    it('gives experience for the level of the skill and is gone', () => {
        let { player, inventory, experience } = create();

        count(inventory, { key: 'mediumlamp2' });
        player.useLamp(175, Modules.Skills.Cooking);

        assert.deepEqual(experience, { Cooking: 50 * 175 });
        assert.ok(!inventory.hasItem('mediumlamp2'));

        // There's none left.
        player.useLamp(175, Modules.Skills.Fishing);
        assert.deepEqual(experience, { Cooking: 50 * 175 });
    });

    it('only works for lamps that the player has and for skills that exist', () => {
        let { player, inventory, experience } = create();

        count(inventory, { key: 'smalllamp' });
        count(inventory, { key: 'apple' });

        for (let [amount, skill] of [
            [300, Modules.Skills.Cooking],
            [0, Modules.Skills.Cooking],
            [undefined, Modules.Skills.Cooking],
            [60, 99],
            [60, undefined],
            [60, 'constructor']
        ])
            player.useLamp(amount as number, skill as Modules.Skills);

        assert.deepEqual(experience, {});
        assert.ok(inventory.hasItem('smalllamp'));
        assert.ok(inventory.hasItem('apple'));
    });

    it('does not teach pacifists how to fight', () => {
        let { player, inventory, experience, messages, modes } = create();

        modes.add(Modules.GameModes.Pacifist);
        count(inventory, { key: 'smalllamp' });

        player.useLamp(60, Modules.Skills.Strength);
        assert.deepEqual(experience, {});
        assert.equal(messages.length, 1);
        assert.ok(inventory.hasItem('smalllamp'));

        player.useLamp(60, Modules.Skills.Mining);
        assert.deepEqual(experience, { Mining: 3000 });
    });
});
