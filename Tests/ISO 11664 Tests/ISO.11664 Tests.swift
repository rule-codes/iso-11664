import ISO_11664
import Testing

enum `ISO.11664 Tests` {}

extension `ISO.11664 Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `ISO.11664 Tests`.Test.Unit {

    @Test
    func `the old path and the path under the part are the same type`() {
        #expect(ISO.`11664`.Observer.self == ISO.`11664`.`1`.Observer.self)
        #expect(ISO.`11664`.Tristimulus.self == ISO.`11664`.`3`.Tristimulus.self)
        #expect(ISO.`11664`.LAB.self == ISO.`11664`.`4`.LAB.self)
        #expect(ISO.`11664`.LCH.self == ISO.`11664`.`4`.LCH.self)
    }
}
