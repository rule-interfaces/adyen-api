extension Adyen {
    @frozen public enum Region: String, Hashable, Sendable, CaseIterable {
        case europe = ""
        case australia = "-au"
        case unitedStates = "-us"
        case eastAsia = "-apse"
        case northeastAsia = "-nea"
    }
}
