import Quest from '../quest';
import Data from '../../../../../../../data/quests/bowmastersrequest.json';

export default class Bowmastersrequest extends Quest {
    public constructor(key: string) {
        super(key, Data);
    }
}
