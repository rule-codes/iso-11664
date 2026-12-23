extension ISO.`11664`.`1`.Observer {
    public func matching(at nanometres: Double) -> ISO.`11664`.`3`.Tristimulus {
        let values = values(at: nanometres)
        return ISO.`11664`.`3`.Tristimulus(x: values.x, y: values.y, z: values.z)
    }
}
