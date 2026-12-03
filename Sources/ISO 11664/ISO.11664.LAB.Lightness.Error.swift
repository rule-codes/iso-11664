extension ISO.`11664`.LAB.Lightness {
    /// A lightness outside 0 through 100.
    public struct Error: Swift::Error, Sendable, CustomStringConvertible {
        public let value: Double
    }
}

extension ISO.`11664`.LAB.Lightness.Error {
    public static let validRange: ClosedRange<Double> = 0...100

    public var description: String {
        "LAB lightness \(value) is out of valid range \(Self.validRange)"
    }
}
