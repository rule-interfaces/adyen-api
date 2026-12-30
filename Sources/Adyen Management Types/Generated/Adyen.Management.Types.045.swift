import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreAndForward: Hashable, Sendable, JSON.Coded {
        @Named("maxAmount")
        public var maxAmount: [Adyen.Management.MinorUnitsMonetaryValue]?
        @Named("maxPayments")
        public var maxPayments: Int32?
        @Named("supportedCardTypes")
        public var supportedCardTypes: Adyen.Management.SupportedCardTypes?

        public init(maxAmount: [Adyen.Management.MinorUnitsMonetaryValue]? = nil, maxPayments: Int32? = nil, supportedCardTypes: Adyen.Management.SupportedCardTypes? = nil) {
            self.maxAmount = maxAmount
            self.maxPayments = maxPayments
            self.supportedCardTypes = supportedCardTypes
        }
    }
}
