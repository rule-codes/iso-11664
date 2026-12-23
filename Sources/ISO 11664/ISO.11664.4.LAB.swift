extension ISO.`11664`.`4` {
    @frozen public struct LAB: Hashable {
        public var l: Double
        public var a: Double
        public var b: Double

        public init(l: Double, a: Double, b: Double) {
            self.l = l.clamped(to: 0...100)
            self.a = a
            self.b = b
        }
    }
}

extension ISO.`11664`.`4`.LAB {
    public init(l: Lightness, a: Double, b: Double) {
        self.l = l.value
        self.a = a
        self.b = b
    }
}

extension ISO.`11664`.`4`.LAB {
    public static let black = Self(l: 0, a: 0, b: 0)

    public static let white = Self(l: 100, a: 0, b: 0)
}

extension Double {
    func clamped(to range: ClosedRange<Double>) -> Double {
        isNaN ? range.lowerBound : min(max(self, range.lowerBound), range.upperBound)
    }
}
