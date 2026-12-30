import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transactions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInstrument: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var reference: String?
        @Named("tokenType")
        public var tokenType: String?

        public init(description: String? = nil, id: String? = nil, reference: String? = nil, tokenType: String? = nil) {
            self.description = description
            self.id = id
            self.reference = reference
            self.tokenType = tokenType
        }
    }
}
