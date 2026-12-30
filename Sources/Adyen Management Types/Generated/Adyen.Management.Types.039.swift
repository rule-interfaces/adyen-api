import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payment: Hashable, Sendable, JSON.Coded {
        @Named("contactlessCurrency")
        public var contactlessCurrency: String?
        @Named("hideMinorUnitsInCurrencies")
        public var hideMinorUnitsInCurrencies: [String]?
        @Named("manualKeyEntry")
        public var manualKeyEntry: Adyen.Management.ManualKeyEntry?
        @Named("preAuthorization")
        public var preAuthorization: Adyen.Management.PreAuthorization?
        @Named("preferredAlternativePaymentMethod")
        public var preferredAlternativePaymentMethod: String?
        @Named("skipShopperAidSelection")
        public var skipShopperAidSelection: Bool?
        @Named("transactionLimits")
        public var transactionLimits: Adyen.Management.TransactionLimits?

        public init(
            contactlessCurrency: String? = nil,
            hideMinorUnitsInCurrencies: [String]? = nil,
            manualKeyEntry: Adyen.Management.ManualKeyEntry? = nil,
            preAuthorization: Adyen.Management.PreAuthorization? = nil,
            preferredAlternativePaymentMethod: String? = nil,
            skipShopperAidSelection: Bool? = nil,
            transactionLimits: Adyen.Management.TransactionLimits? = nil
        ) {
            self.contactlessCurrency = contactlessCurrency
            self.hideMinorUnitsInCurrencies = hideMinorUnitsInCurrencies
            self.manualKeyEntry = manualKeyEntry
            self.preAuthorization = preAuthorization
            self.preferredAlternativePaymentMethod = preferredAlternativePaymentMethod
            self.skipShopperAidSelection = skipShopperAidSelection
            self.transactionLimits = transactionLimits
        }
    }
}
