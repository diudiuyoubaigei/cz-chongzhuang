import Quest from '../quest';
import Data from '../../../../../../../data/quests/anvilsapprentice.json';

export default class Anvilsapprentice extends Quest {
    public constructor(key: string) {
        super(key, Data);
    }
}
