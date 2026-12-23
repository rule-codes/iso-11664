extension ISO.`11664`.`4`.LAB {
    @frozen public struct Lightness: Hashable {
        public let value: Double

        public init(_ value: Double) throws(Error) {
            guard value >= 0 && value <= 100 else {
                throw Error(value: value)
            }
            self.value = value
        }

        public init(clamping value: Double) {
            self.value = value.clamped(to: 0...100)
        }
    }
}
