extension Adyen {
    @frozen public enum Host: String, Hashable, Sendable, CaseIterable {
        case accountHolders = "cal"
        case authentication = "authe"
        case balanceControl = "balance-control"
        case balancePlatform = "balanceplatform-api"
        case checkout
        case customerArea = "ca"
        case device = "device-api"
        case documentCollector = "document-collector"
        case legalEntity = "kyc"
        case management
        case openBanking = "obgateway"
        case payment = "pal"
        case softPOS = "softposconfig"
        case terminalManagement = "postfmapi"
    }
}

extension Adyen.Host {
    public func address(in environment: Adyen.Environment) -> String {
        switch (self, environment) {
        case (.authentication, .test): "https://test.adyen.com"
        case (_, .test): "https://\(rawValue)-test.adyen.com"

        case (.checkout, .live(let prefix, _)), (.payment, .live(let prefix, _)):
            "https://\(prefix)-\(rawValue)-live.adyenpayments.com"

        case (.device, .live(_, let region)), (.softPOS, .live(_, let region)):
            "https://\(rawValue)-live\(region.rawValue).adyen.com"

        case (_, .live): "https://\(rawValue)-live.adyen.com"
        }
    }
}
