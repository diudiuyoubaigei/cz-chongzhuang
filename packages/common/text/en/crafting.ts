import { Modules } from '@kaetram/common/network';

export default {
    INVALID_LEVEL(type: Modules.Skills, level: number) {
        switch (type) {
            case Modules.Skills.Fletching: {
                return `制箭达到 ${level} 级才能制作它。`;
            }

            case Modules.Skills.Chiseling:
            case Modules.Skills.Crafting: {
                return `制作达到 ${level} 级才能制作它。`;
            }

            case Modules.Skills.Cooking: {
                return `烹饪达到 ${level} 级才能制作它。`;
            }

            case Modules.Skills.Smithing: {
                return `锻造达到 ${level} 级才能制作它。`;
            }

            case Modules.Skills.Smelting: {
                return `锻造达到 ${level} 级才能制作它。`;
            }

            case Modules.Skills.Alchemy: {
                return `炼金达到 ${level} 级才能制作它。`;
            }

            default: {
                return 'INVALID_LEVEL() NOT IMPLEMENTED';
            }
        }
    }
};
