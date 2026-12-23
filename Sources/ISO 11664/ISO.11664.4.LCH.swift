import ISO_9899

extension ISO.`11664`.`4` {
    @frozen public struct LCH: Hashable {
        public var l: Double
        public var c: Double
        public var h: Double

        public init(l: Double, c: Double, h: Double) {
            self.l = l.clamped(to: 0...100)
            self.c = max(0, c)
            self.h = h.truncatingRemainder(dividingBy: 360)
            if self.h < 0 { self.h += 360 }
        }
    }
}

extension ISO.`11664`.`4`.LCH {
    public static let black = Self(l: 0, c: 0, h: 0)

    public static let white = Self(l: 100, c: 0, h: 0)
}

extension ISO.`11664`.`4`.LCH {
    public init(_ lab: ISO.`11664`.`4`.LAB) {
        let c = ISO.`9899`.Math.sqrt(lab.a * lab.a + lab.b * lab.b)
        let h = ISO.`9899`.Math.atan2(lab.b, lab.a) * 180.0 / Double.pi
        self.init(l: lab.l, c: c, h: h)
    }
}

extension ISO.`11664`.`4`.LAB {
    public init(_ lch: ISO.`11664`.`4`.LCH) {
        let radians = lch.h * Double.pi / 180.0
        self.init(l: lch.l, a: lch.c * ISO.`9899`.Math.cos(radians), b: lch.c * ISO.`9899`.Math.sin(radians))
    }
}
