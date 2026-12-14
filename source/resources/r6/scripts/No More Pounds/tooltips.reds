module NoMorePounds.Tooltips

import NoMorePounds.ConversionUtils.FormatToKilograms

@wrapMethod(CyberdeckTooltip)
protected func UpdateWeight(weight: Float) -> Void {
    wrappedMethod(weight);
    inkTextRef.SetText(this.m_itemWeightText, FormatToKilograms(weight));
}

@wrapMethod(ItemTooltipController)
protected func UpdateWeight() -> Void {
    wrappedMethod();
    let itemData: wref<gameItemData> = InventoryItemData.GetGameItemData(this.m_data.inventoryItemData);
    // It writes weight values into this field despite its name. Yeah, WTF?
    inkTextRef.SetText(this.m_requireLevelText, FormatToKilograms(itemData.GetStatValueByType(gamedataStatType.Weight)));
}

@wrapMethod(ItemTooltipBottomModule)
public func Update(data: ref<MinimalItemTooltipData>) -> Void {
    wrappedMethod(data);
    inkTextRef.SetText(this.m_weightText, FormatToKilograms(data.weight));
}

@wrapMethod(ItemTooltipBottomModule)
private func UpdateWeightVisibility(data: wref<UIInventoryItem>) -> Void {
    wrappedMethod(data);
    inkTextRef.SetText(this.m_weightText, FormatToKilograms(data.GetWeight()));
}

@wrapMethod(NewItemTooltipBottomModule)
public func Update(data: ref<MinimalItemTooltipData>) -> Void {
    wrappedMethod(data);
    inkTextRef.SetText(this.m_weightText, FormatToKilograms(data.weight));
}

@wrapMethod(NewItemTooltipBottomModule)
public func NEW_Update(data: wref<UIInventoryItem>, player: wref<PlayerPuppet>, m_overridePrice: Int32) -> Void {
    wrappedMethod(data, player, m_overridePrice);
    inkTextRef.SetText(this.m_weightText, FormatToKilograms(data.GetWeight()));
}
