extension Adyen {
    @frozen public enum Environment: Hashable, Sendable {
        case test
        case live(prefix: String, region: Adyen.Region = .europe)
    }
}
