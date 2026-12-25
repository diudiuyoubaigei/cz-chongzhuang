import Quest from '../quest';
import Data from '../../../../../../../data/quests/thenotsogreatpotato.json';

export default class Thenotsogreatpotato extends Quest {
    public constructor(key: string) {
        super(key, Data);
    }
}
