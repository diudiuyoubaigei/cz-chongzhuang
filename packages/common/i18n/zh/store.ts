export default {
    WARNING_DUPLICATE: 'Duplicate item key found in store: ',
    INVALID_STORE: 'Tried to parse a non-existent store.',
    INVALID_STORE_REFRESH: 'Tried to refresh invalid store: ',
    INVALID_ITEM_SELECTION: '选择的物品无效。',
    PURCHASE_INVALID_STORE: 'tried purchasing an item that does not exist store: ',
    SELL_INVALID_ITEM: 'tried selling an invalid item.',
    ITEM_OUT_OF_STOCK: '这件物品暂时缺货。',
    NOT_ENOUGH_CURRENCY: '你的钱不够买这件物品。',
    NOT_ENOUGH_SPACE: '你的背包空间不够了。',
    CANNOT_SELL_ITEM: '这件物品不能卖。',
    ACTION_STORE_NOT_OPEN: 'Tried to perform an action on a store that is not open.',
    CHEATER: '你已被标记为作弊，不能购买任何东西。',
    RESTRICTED_STORE: '这家店不收任何东西。',
    RESTRICTED_ITEM: '这件物品不能在这里卖。',
    INVALID_ITEM_COUNT: '输入的物品数量无效。',
    HOLLOW_ADMIN: '你是管理员，不能参与游戏经济。'
} as const;
