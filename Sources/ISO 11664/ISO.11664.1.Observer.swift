extension ISO.`11664`.`1` {
    @frozen public struct Observer: Hashable {
        public var evaluation: Evaluation

        public init(evaluation: Evaluation) {
            self.evaluation = evaluation
        }
    }
}

extension ISO.`11664`.`1`.Observer {
    public static let analytic = Self(evaluation: .analytic)
}

extension ISO.`11664`.`1`.Observer {
    func values(at nanometres: Double) -> (x: Double, y: Double, z: Double) {
        switch evaluation {
        case .analytic:
            (
                x: Lobe.x.0(nanometres) + Lobe.x.1(nanometres) + Lobe.x.2(nanometres),
                y: Lobe.y.0(nanometres) + Lobe.y.1(nanometres),
                z: Lobe.z.0(nanometres) + Lobe.z.1(nanometres)
            )
        }
    }
}
