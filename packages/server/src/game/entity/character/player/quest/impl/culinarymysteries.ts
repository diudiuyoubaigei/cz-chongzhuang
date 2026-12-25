import Quest from '../quest';
import Data from '../../../../../../../data/quests/culinarymysteries.json';

export default class Culinarymysteries extends Quest {
    public constructor(key: string) {
        super(key, Data);
    }
}
