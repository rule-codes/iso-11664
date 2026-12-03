import ISO_9899_Core

extension ISO.`11664` {
    /// A place in CIE 1976 L*a*b* in polar form (ISO/CIE 11664-4): lightness L* as `l`, chroma C*ab as `c` and
    /// hue angle hab in degrees as `h`.
    public struct LCH: Sendable, Hashable {
        public var l: Double
        public var c: Double
        public var h: Double

        /// A place with lightness clamped to 0 through 100, a negative chroma raised to 0 and the hue wrapped into 0
        /// up to 360 degrees.
        public init(l: Double, c: Double, h: Double) {
            self.l = l.clamped(to: 0...100)
            self.c = max(0, c)
            self.h = h.truncatingRemainder(dividingBy: 360)
            if self.h < 0 { self.h += 360 }
        }
    }
}

extension ISO.`11664`.LCH {
    public static let black = Self(l: 0, c: 0, h: 0)

    public static let white = Self(l: 100, c: 0, h: 0)
}

extension ISO.`11664`.LCH {
    /// The polar form of a place: C*ab = √(a*² + b*²), hab = atan2(b*, a*) in degrees.
    public init(_ lab: ISO.`11664`.LAB) {
        let c = ISO.`9899`.Math.sqrt(lab.a * lab.a + lab.b * lab.b)
        let h = ISO.`9899`.Math.atan2(lab.b, lab.a) * 180.0 / Double.pi
        self.init(l: lab.l, c: c, h: h)
    }
}

extension ISO.`11664`.LAB {
    /// The Cartesian form of a polar place: a* = C*ab cos hab, b* = C*ab sin hab.
    public init(_ lch: ISO.`11664`.LCH) {
        let radians = lch.h * Double.pi / 180.0
        self.init(l: lch.l, a: lch.c * ISO.`9899`.Math.cos(radians), b: lch.c * ISO.`9899`.Math.sin(radians))
    }
}
