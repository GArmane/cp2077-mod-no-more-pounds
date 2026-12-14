// Shared conversion functions.
module NoMorePounds.ConversionUtils

public func HorsepowerToKilowatts(hp: Float) -> Float {
    // Conversion factor: 1 HP = 0.7457 kW
    return hp * 0.7457;
}

public func PoundsToKilograms(pounds: Float) -> Float {
    // Conversion factor: 1 lb = 0.45359237 kg
    return pounds * 0.45359237;
}

public func FormatToKilograms(pounds: Float) -> String {
    return FloatToStringPrec(PoundsToKilograms(pounds), 1) + " kg";
}

public func FormatCarryCapacity(currentPounds: Float, maxPounds: Int32) -> String {
    let current: Int32 = RoundMath(PoundsToKilograms(currentPounds));
    let max: Int32 = RoundMath(PoundsToKilograms(Cast<Float>(maxPounds)));
    return IntToString(current) + "/" + IntToString(max) + " kg";
}
