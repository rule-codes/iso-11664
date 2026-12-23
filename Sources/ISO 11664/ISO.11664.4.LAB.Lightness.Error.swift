extension ISO.`11664`.`4`.LAB.Lightness {
    @frozen public struct Error: Swift::Error, CustomStringConvertible {
        public let value: Double
    }
}

extension ISO.`11664`.`4`.LAB.Lightness.Error {
    public static let validRange: ClosedRange<Double> = 0...100

    public var description: String {
        var text = "LAB lightness "
        text.reserveCapacity(64)
        value.write(to: &text)
        text += " is out of valid range "
        Self.validRange.lowerBound.write(to: &text)
        text += "..."
        Self.validRange.upperBound.write(to: &text)
        return text
    }
}

extension ISO.`11664`.`4`.LAB.Lightness.Error: Swift.Equatable {}
extension ISO.`11664`.`4`.LAB.Lightness.Error: Swift.Hashable {}
