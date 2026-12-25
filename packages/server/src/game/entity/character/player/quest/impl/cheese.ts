import Quest from '../quest';
import Data from '../../../../../../../data/quests/cheese.json';

export default class Cheese extends Quest {
    public constructor(key: string) {
        super(key, Data);
    }
}
