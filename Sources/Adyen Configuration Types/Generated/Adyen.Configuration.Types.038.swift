import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInstrumentGroup: Hashable, Sendable, JSON.Coded {
        @Named("balancePlatform")
        public var balancePlatform: String
        @Named("txVariant")
        public var txVariant: String
        public var description: String?
        public var id: String?
        public var properties: [String: String]?
        public var reference: String?

        public init(balancePlatform: String, txVariant: String, description: String? = nil, id: String? = nil, properties: [String: String]? = nil, reference: String? = nil) {
            self.balancePlatform = balancePlatform
            self.txVariant = txVariant
            self.description = description
            self.id = id
            self.properties = properties
            self.reference = reference
        }
    }
}
