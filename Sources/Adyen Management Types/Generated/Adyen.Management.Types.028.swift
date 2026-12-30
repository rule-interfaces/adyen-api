import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gratuity: Hashable, Sendable, JSON.Coded {
        @Named("allowCustomAmount")
        public var allowCustomAmount: Bool?
        public var currency: String?
        @Named("predefinedTipEntries")
        public var predefinedTipEntries: [String]?
        @Named("usePredefinedTipEntries")
        public var usePredefinedTipEntries: Bool?

        public init(allowCustomAmount: Bool? = nil, currency: String? = nil, predefinedTipEntries: [String]? = nil, usePredefinedTipEntries: Bool? = nil) {
            self.allowCustomAmount = allowCustomAmount
            self.currency = currency
            self.predefinedTipEntries = predefinedTipEntries
            self.usePredefinedTipEntries = usePredefinedTipEntries
        }
    }
}
