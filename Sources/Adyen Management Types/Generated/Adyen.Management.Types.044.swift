import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Standalone: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String?
        @Named("enableGratuities")
        public var enableGratuities: Bool?
        @Named("enableStandalone")
        public var enableStandalone: Bool?
        @Named("merchantReference")
        public var merchantReference: String?
        @Named("showMerchantReference")
        public var showMerchantReference: Bool?
        @Named("showStandalonePaymentButton")
        public var showStandalonePaymentButton: Bool?

        public init(
            currencyCode: String? = nil,
            enableGratuities: Bool? = nil,
            enableStandalone: Bool? = nil,
            merchantReference: String? = nil,
            showMerchantReference: Bool? = nil,
            showStandalonePaymentButton: Bool? = nil
        ) {
            self.currencyCode = currencyCode
            self.enableGratuities = enableGratuities
            self.enableStandalone = enableStandalone
            self.merchantReference = merchantReference
            self.showMerchantReference = showMerchantReference
            self.showStandalonePaymentButton = showStandalonePaymentButton
        }
    }
}
