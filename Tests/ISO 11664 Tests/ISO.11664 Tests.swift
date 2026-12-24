import ISO_11664
import Testing

@Suite
struct `ISO.11664 Tests` {
    @Test
    func `the family's namespace is named by its number`() {
        #expect("\(ISO.`11664`.self)" == "`11664`")
    }
}
