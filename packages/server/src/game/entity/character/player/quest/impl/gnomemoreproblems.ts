import Quest from '../quest';
import Data from '../../../../../../../data/quests/gnomemoreproblems.json';

export default class Gnomemoreproblems extends Quest {
    public constructor(key: string) {
        super(key, Data);
    }
}
