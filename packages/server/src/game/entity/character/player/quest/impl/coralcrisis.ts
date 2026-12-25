import Quest from '../quest';
import Data from '../../../../../../../data/quests/coralcrisis.json';

export default class Coralcrisis extends Quest {
    public constructor(key: string) {
        super(key, Data);
    }
}
