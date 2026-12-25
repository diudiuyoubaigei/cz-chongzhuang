import QuestIndex from './quest/impl';

import { Modules, Opcodes } from '@kaetram/common/network';
import { QuestPacket } from '@kaetram/common/network/impl';

import type { PointerData } from '@kaetram/common/network/impl/pointer';
import type { PopupData } from '@kaetram/common/types/popup';
import type { QuestData, SerializedQuest } from '@kaetram/common/network/impl/quest';
import type Player from './player';
import type Quest from './quest/quest';
import type NPC from '../../npc/npc';
import type Mob from '../mob/mob';

/**
 * Initialize all the quests on a player instance basis. The previous
 * system used a controller and it was quite clunky. Load all quests
 * when a player logs in, and update data for each.
 */

export default class Quests {
    // All the quests are contained here.
    private quests: { [key: string]: Quest } = {};

    private loadCallback?: () => void;

    public constructor(private player: Player) {
        let progress = this.handleProgress.bind(this),
            pointer = this.handlePointer.bind(this),
            popup = this.handlePopup.bind(this),
            start = this.handleInterface.bind(this);

        // Iterates through the quest indices and initializes them.
        for (let key in QuestIndex) {
            let quest = new QuestIndex[key as keyof typeof QuestIndex](key);

            this.quests[key] = quest;

            quest.onProgress(progress);
            quest.onPointer(pointer);
            quest.onPopup(popup);
            quest.onStart(start);
        }
    }

    /**
     * Loads the quest data from the database into
     * the player's instance.
     * @param questInfo Array containing data for each quest.
     */

    public load(questInfo: QuestData[]): void {
        for (let info of questInfo) {
            let quest = this.get(info.key);

            /**
             * If the quest exists we set the stage without creating a callback (so we don't send anything
             * to the player upon logging in). We also load the completed sub stages into the quest.
             */

            if (quest) {
                quest.setStage(info.stage, info.subStage, false);
                quest.setCompletedSubStages(info.completedSubStages);
            }
        }

        // Trigger `loaded()` when we have no database information.
        if (questInfo.length === 0) this.forEachQuest((quest: Quest) => quest.loaded());

        this.loadCallback?.();
    }

    /**
     * The callback function for when a quest advances in stages.
     * @param key The quest's key.
     * @param stage The stage we are progressing to.
     * @param subStage The sub stage we are progressing to.
     */

    private handleProgress(key: string, stage: number, subStage: number): void {
        this.player.send(
            new QuestPacket(Opcodes.Quest.Progress, {
                key,
                stage,
                subStage
            })
        );

        // Update region when quest is completed.
        if (this.get(key).isFinished()) {
            this.player.updateRegion();
            this.player.world.guilds.contribute(this.player, 'quest');
        }

        // Stop skills when quest progress is made.
        this.player.skills.stop();

        this.player.updateEntities();
        this.player.save();

        // The end of the tutorial is when players choose a game mode.
        if (key === 'tutorial') this.player.askMode();
    }

    /**
     * The callback handler for when a quest requests pointer information
     * to be sent to the client. Generally happens upon loading the Tutorial
     * quest.
     * @param pointer Pointer information from the current stage.
     */

    private handlePointer(pointer: PointerData): void {
        this.player.pointer(pointer);
    }

    /**
     * Callback handler for when the quest requests to display a popup.
     * @param popup Popup information such as title, text, colour.
     */

    private handlePopup(popup: PopupData): void {
        this.player.popup(popup.title, popup.text, popup.colour);
    }

    /**
     * Handles displaying an interface with the quest start. This is an interface
     * that the player must manually accept before starting the quest.
     * @param key The key for which we want to display the interface for (used to extract the quest information
     * on the client side (i.e. name, description, rewards, etc.))
     */

    private handleInterface(key: string): void {
        this.player.send(new QuestPacket(Opcodes.Quest.Start, { key }));
    }

    /**
     * Grabs a quest with the key specified. Will return
     * undefined if the key is invalid.
     * @param key The quest key.
     * @returns Quest pertaining to the `key` parameter.
     */

    public get(key: string): Quest {
        return this.quests[key];
    }

    /**
     * Checks all the quests at their current stage if the requirement
     * is to interact with the given NPC and return the quest.
     * @param npc The NPC we are checking the quest stage against.
     * @param includeComplete Whether to include completed quests in the search.
     * @returns The quest currently requiring interaction with the NPC.
     */

    public getQuestFromNPC(npc: NPC, includeComplete = false): Quest | undefined {
        let quests: Quest[] = [];

        this.forEachQuest((quest: Quest) => {
            if (quest.isFinished() && !includeComplete) return;
            if (!quest.hasNPC(npc.key)) return;
            if (!quest.hasRequirements(this.player)) return;

            quests.push(quest);
        });

        if (includeComplete) return quests[0];

        /**
         * An NPC can be part of several quests. The one that is waiting for the player to talk to them
         * comes first, followed by the ones that start with them and those that they have already been
         * a part of. Otherwise the player would be stuck until they have finished a quest that they
         * may not even know of.
         */
        return (
            quests.find((quest) => quest.isStarted() && quest.isCurrentNPC(npc.key)) ||
            quests.find((quest) => quest.isCurrentNPC(npc.key)) ||
            quests.find((quest) => quest.isPreviousNPC(npc.key))
        );
    }

    /**
     * Searches through the quests and sees if the mob passed as a parameter
     * corresponds to the currently active quests.
     * @param mob The mob we are checking in all the quests.
     * @returns The quests that need the mob to be killed, the same mob may count for several.
     */

    public getQuestsFromMob(mob: Mob): Quest[] {
        let quests: Quest[] = [];

        this.forEachQuest((quest) => {
            // Skip if the quest isn't started or if the quest is finished.
            if (quest.isFinished() || !quest.isStarted()) return;

            let { task, mob: mobs } = quest.getStageData();

            // Skip if the stage is not to kill a mob, or if it's about other mobs.
            if (task === 'kill' && mobs?.includes(mob.key)) quests.push(quest);
        });

        return quests;
    }

    /**
     * Finishes all of the quests that cannot be completed without fighting. There's no reward
     * for doing so, but the places that they lead to become available.
     */

    public skipFights(): void {
        this.forEachQuest((quest: Quest) => {
            if (quest.requiresFighting() && !quest.isFinished()) quest.skip();
        });

        this.player.send(new QuestPacket(Opcodes.Quest.Batch, this.serialize(true)));

        // Doors and tiles may depend on the quests.
        this.player.updateRegion();
        this.player.updateEntities();
    }

    /**
     * Checks if the player has finished the tutorial.
     * @returns True if the tutorial cannot be found otherwise whether or not the quest is finished.
     */

    public isTutorialFinished(): boolean {
        // Uses the default key from the constants.
        let quest = this.quests[Modules.Constants.TUTORIAL_QUEST_KEY];

        // Default to true if the quest is not found.
        if (!quest) return true;

        // If the quest exists we return its status.
        return quest.isFinished();
    }

    /**
     * Used for checking whether the player can attack within the tutorial. Due to people
     * farming the tutorial area, we need to limit the times they are allowed to attack.
     * They can only kill mobs within the tutorial if that is the current task.
     * @returns Whether or not the tutorial task is that of a kill task.
     */

    public canAttackInTutorial(): boolean {
        if (this.isTutorialFinished()) return true;

        return !!this.get(Modules.Constants.TUTORIAL_QUEST_KEY)?.isKillTask();
    }

    /**
     * Similar to `canAttackInTutorial` but for cutting trees. We want to prevent
     * people from sitting in the tutorial area and continuously cutting trees.
     * @returns Whether or not the tutorial task is that of a cut tree task.
     */

    public canCutTreesInTutorial(): boolean {
        if (this.isTutorialFinished()) return true;

        return !!this.get(Modules.Constants.TUTORIAL_QUEST_KEY)?.isCutTreeTask();
    }

    /**
     * Similar to `canAttackInTutorial` but for fishing. We want to prevent
     * people from sitting in the tutorial area and continuously fishing.
     * @returns Whether or not the tutorial task is that of a fish task.
     */

    public canFishInTutorial(): boolean {
        if (this.isTutorialFinished()) return true;

        return !!this.get(Modules.Constants.TUTORIAL_QUEST_KEY)?.isFishingTask();
    }

    /**
     * Iterates through all the quests and serializes them (saving the
     * key and progress of each one) and returns a SerializedQuest object.
     * @returns SerializedQuest object containing array of quest data.
     */

    public serialize(batch = false): SerializedQuest {
        let quests: QuestData[] = [];

        this.forEachQuest((quest: Quest) => quests.push(quest.serialize(batch)));

        return {
            quests
        };
    }

    /**
     * Iterates through all the quests and makes a callback for each one.
     * @param callback Quest currently being iterated.
     */

    public forEachQuest(callback: (quest: Quest) => void): void {
        for (let key in this.quests) callback(this.quests[key]);
    }

    /**
     * Callback signal for when the quests are loaded.
     */

    public onLoaded(callback: () => void): void {
        this.loadCallback = callback;
    }
}
