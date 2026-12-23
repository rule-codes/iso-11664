extension ISO.`11664`.`3` {
    @frozen public struct Tristimulus: Hashable {
        public var x: Double
        public var y: Double
        public var z: Double

        public init(x: Double, y: Double, z: Double) {
            self.x = x
            self.y = y
            self.z = z
        }
    }
}

extension ISO.`11664`.`3`.Tristimulus {
    @inlinable
    public init(
        _ power: some Swift.Sequence<Double>,
        from start: Double,
        by interval: Double,
        observer: ISO.`11664`.`1`.Observer
    ) {
        var sum = Self(x: 0, y: 0, z: 0)
        for (index, value) in power.enumerated() {
            let matching = observer.matching(at: start + Double(index) * interval)
            sum.x += value * matching.x * interval
            sum.y += value * matching.y * interval
            sum.z += value * matching.z * interval
        }
        self = sum
    }
}
