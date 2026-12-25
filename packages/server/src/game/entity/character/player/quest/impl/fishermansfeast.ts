import Quest from '../quest';
import Data from '../../../../../../../data/quests/fishermansfeast.json';

export default class Fishermansfeast extends Quest {
    public constructor(key: string) {
        super(key, Data);
    }
}
