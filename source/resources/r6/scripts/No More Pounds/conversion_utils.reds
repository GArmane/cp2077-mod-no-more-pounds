// Shared conversion functions.
module NoMorePounds.ConversionUtils

// TODO: Make it configurable
public static func PRECISION() -> Int32 = 2;

public func HorsepowerToKilowatts(hp: Float) -> Float {
    // Conversion factor: 1 HP = 0.7457 kW
    return hp * 0.7457;
}

public func PoundsToKilograms(pounds: Float) -> Float {
    // Conversion factor: 1 lb = 0.45359237 kg
    return pounds * 0.45359237;
}

public func FormatToKilograms(pounds: Float) -> String {
    return s"\(FloatToStringPrec(PoundsToKilograms(pounds), PRECISION())) kg";
}

public func FormatCarryCapacity(currentPounds: Float, maxPounds: Float) -> String {
    let current: Float = PoundsToKilograms(currentPounds);
    let max: Float = PoundsToKilograms(maxPounds);
    return s"\(FloatToStringPrec(current, PRECISION())) / \(FloatToStringPrec(max, PRECISION())) kg";
}

public func FormatCarryCapacity(currentPounds: Float, maxPounds: Int32) -> String {
    return FormatCarryCapacity(currentPounds, Cast<Float>(maxPounds));
}
