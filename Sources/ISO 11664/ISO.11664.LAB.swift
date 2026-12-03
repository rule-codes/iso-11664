extension ISO.`11664` {
    /// A place in the CIE 1976 L*a*b* colour space (ISO/CIE 11664-4): lightness L* as `l`, from 0 to 100, and the
    /// opponent axes a* and b* as `a` and `b`, unbounded. A place is relative to the white its tristimulus values
    /// were read against.
    public struct LAB: Sendable, Hashable {
        public var l: Double
        public var a: Double
        public var b: Double

        /// A place with its lightness clamped to 0 through 100; a NaN lightness becomes 0.
        public init(l: Double, a: Double, b: Double) {
            self.l = l.clamped(to: 0...100)
            self.a = a
            self.b = b
        }
    }
}

extension ISO.`11664`.LAB {
    public init(l: Lightness, a: Double, b: Double) {
        self.l = l.value
        self.a = a
        self.b = b
    }
}

extension ISO.`11664`.LAB {
    public static let black = Self(l: 0, a: 0, b: 0)

    public static let white = Self(l: 100, a: 0, b: 0)
}

extension Double {
    func clamped(to range: ClosedRange<Double>) -> Double {
        isNaN ? range.lowerBound : min(max(self, range.lowerBound), range.upperBound)
    }
}
