extension ISO.`11664` {
    @frozen public struct Observer: Sendable, Hashable {
        public var evaluation: Evaluation

        public init(evaluation: Evaluation) {
            self.evaluation = evaluation
        }
    }
}

extension ISO.`11664`.Observer {
    public static let analytic = Self(evaluation: .analytic)
}

extension ISO.`11664`.Observer {
    public func matching(at nanometres: Double) -> ISO.`11664`.Tristimulus {
        switch evaluation {
        case .analytic:
            ISO.`11664`.Tristimulus(
                x: Lobe.x.0(nanometres) + Lobe.x.1(nanometres) + Lobe.x.2(nanometres),
                y: Lobe.y.0(nanometres) + Lobe.y.1(nanometres),
                z: Lobe.z.0(nanometres) + Lobe.z.1(nanometres)
            )
        }
    }
}
