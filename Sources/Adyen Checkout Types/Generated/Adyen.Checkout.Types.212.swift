import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputDetail: Hashable, Sendable, JSON.Coded {
        public var configuration: [String: String]?
        public var details: [Adyen.Checkout.SubInputDetail]?
        @Named("inputDetails")
        public var inputDetails: [Adyen.Checkout.SubInputDetail]?
        @Named("itemSearchUrl")
        public var itemSearchUrl: String?
        public var items: [Adyen.Checkout.Item]?
        public var key: String?
        public var optional: Bool?
        public var type: String?
        public var value: String?

        public init(
            configuration: [String: String]? = nil,
            details: [Adyen.Checkout.SubInputDetail]? = nil,
            inputDetails: [Adyen.Checkout.SubInputDetail]? = nil,
            itemSearchUrl: String? = nil,
            items: [Adyen.Checkout.Item]? = nil,
            key: String? = nil,
            optional: Bool? = nil,
            type: String? = nil,
            value: String? = nil
        ) {
            self.configuration = configuration
            self.details = details
            self.inputDetails = inputDetails
            self.itemSearchUrl = itemSearchUrl
            self.items = items
            self.key = key
            self.optional = optional
            self.type = type
            self.value = value
        }
    }
}
