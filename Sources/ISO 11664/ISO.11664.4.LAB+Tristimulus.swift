import ISO_9899

extension ISO.`11664`.`4`.LAB {
    public init(_ tristimulus: ISO.`11664`.`3`.Tristimulus, white: ISO.`11664`.`3`.Tristimulus) {
        func f(_ t: Double) -> Double {
            guard t > Self.epsilon else {
                return (Self.kappa * t + 16.0) / 116.0
            }
            return ISO.`9899`.Math.cbrt(t)
        }
        let fx = f(tristimulus.x / white.x)
        let fy = f(tristimulus.y / white.y)
        let fz = f(tristimulus.z / white.z)
        self.init(l: 116.0 * fy - 16.0, a: 500.0 * (fx - fy), b: 200.0 * (fy - fz))
    }
}

extension ISO.`11664`.`3`.Tristimulus {
    public init(_ lab: ISO.`11664`.`4`.LAB, white: ISO.`11664`.`3`.Tristimulus) {
        let epsilon = ISO.`11664`.`4`.LAB.epsilon
        let kappa = ISO.`11664`.`4`.LAB.kappa

        let fy = (lab.l + 16.0) / 116.0
        let fx = lab.a / 500.0 + fy
        let fz = fy - lab.b / 200.0

        let fx3 = fx * fx * fx
        let fz3 = fz * fz * fz

        let xr = fx3 > epsilon ? fx3 : (116.0 * fx - 16.0) / kappa
        let yr = lab.l > kappa * epsilon ? ISO.`9899`.Math.pow(fy, 3) : lab.l / kappa
        let zr = fz3 > epsilon ? fz3 : (116.0 * fz - 16.0) / kappa

        self.init(x: xr * white.x, y: yr * white.y, z: zr * white.z)
    }
}

extension ISO.`11664`.`4`.LAB {
    static let epsilon: Double = 216.0 / 24389.0

    static let kappa: Double = 24389.0 / 27.0
}
