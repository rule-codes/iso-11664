#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO
    import ISO_11664
    import Testing

    extension Allocations {
        static let lightnessError: ISO.`11664`.`4`.LAB.Lightness.Error = {
            do throws(ISO.`11664`.`4`.LAB.Lightness.Error) {
                _ = try ISO.`11664`.`4`.LAB.Lightness(200)
                preconditionFailure()
            } catch {
                return error
            }
        }()

        static let power: [Double] = [0.25, 0.5, 1, 0.5, 0.25]

        @Test
        func `ISO.11664.4.LAB.Lightness.Error.description makes at most one allocation`() {
            Self.record("ISO.`11664`.`4`.LAB.Lightness.Error.description", expected: 1) {
                Benchmark.consume(Self.lightnessError.description)
            }
        }

        @Test
        func `ISO.11664.3.Tristimulus.init(_:from:by:observer:) makes no allocation`() {
            Self.record("ISO.`11664`.`3`.Tristimulus.init(_:from:by:observer:)", expected: 0) {
                Benchmark.consume(
                    ISO.`11664`.`3`.Tristimulus(Self.power, from: 500, by: 10, observer: .analytic)
                )
            }
        }
    }
#endif
