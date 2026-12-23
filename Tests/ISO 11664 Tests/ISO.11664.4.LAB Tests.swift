import ISO_11664
import Testing

enum `ISO.11664.4.LAB Tests` {}

extension `ISO.11664.4.LAB Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `ISO.11664.4.LAB Tests`.Test.Unit {
    typealias LAB = ISO.`11664`.`4`.LAB
    typealias LCH = ISO.`11664`.`4`.LCH
    typealias Tristimulus = ISO.`11664`.`3`.Tristimulus

    static let d50 = Tristimulus(x: 0.96422, y: 1.0, z: 0.82521)

    @Test
    func `the white is at L 100 and black at L 0`() {
        let white = LAB(Self.d50, white: Self.d50)
        #expect(abs(white.l - 100) < 1e-9 && abs(white.a) < 1e-9 && abs(white.b) < 1e-9)
        let black = LAB(Tristimulus(x: 0, y: 0, z: 0), white: Self.d50)
        #expect(abs(black.l) < 1e-9 && abs(black.a) < 1e-9 && abs(black.b) < 1e-9)
    }

    @Test
    func `tristimulus values are the inverse of LAB, above and below epsilon`() {
        for lab in [LAB(l: 50, a: 20, b: -30), LAB(l: 5, a: 2, b: -3), LAB(l: 90, a: -40, b: 60)] {
            let back = LAB(Tristimulus(lab, white: Self.d50), white: Self.d50)
            #expect(abs(back.l - lab.l) < 1e-9 && abs(back.a - lab.a) < 1e-9 && abs(back.b - lab.b) < 1e-9)
        }
    }

    @Test
    func `lightness is clamped to 0 through 100 and NaN becomes 0`() {
        #expect(LAB(l: 150, a: 0, b: 0).l == 100)
        #expect(LAB(l: -5, a: 0, b: 0).l == 0)
        #expect(LAB(l: .nan, a: 0, b: 0).l == 0)
    }

    @Test
    func `Lightness throws outside 0 through 100`() throws {
        #expect(try LAB.Lightness(50).value == 50)
        #expect(LAB.Lightness(clamping: 150).value == 100)
        #expect(throws: LAB.Lightness.Error.self) {
            _ = try LAB.Lightness(-10)
        }
    }

    @Test
    func `a Lightness gives the same color as its value`() throws {
        #expect(LAB(l: try LAB.Lightness(50), a: 20, b: -30) == LAB(l: 50, a: 20, b: -30))
    }

    @Test
    func `LAB to LCH`() {
        let lch = LCH(LAB(l: 50, a: 25, b: 25))
        #expect(abs(lch.l - 50) < 0.01)
        #expect(abs(lch.c - 35.36) < 0.1)
        #expect(abs(lch.h - 45) < 0.1)
    }

    @Test
    func `LCH to LAB`() {
        let lab = LAB(LCH(l: 50, c: 50, h: 90))
        #expect(abs(lab.l - 50) < 0.01)
        #expect(abs(lab.a) < 0.01)
        #expect(abs(lab.b - 50) < 0.01)
    }

    @Test
    func `LCH raises a negative chroma to 0 and wraps the hue`() {
        let lch = LCH(l: 50, c: -1, h: -90)
        #expect(lch.c == 0)
        #expect(lch.h == 270)
    }
}
