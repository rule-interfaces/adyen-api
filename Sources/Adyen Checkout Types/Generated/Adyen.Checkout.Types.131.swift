public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryMethod: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount?
        public var description: String?
        public var reference: String?
        public var selected: Bool?
        public var type: String?

        public init(amount: Adyen.Checkout.Amount? = nil, description: String? = nil, reference: String? = nil, selected: Bool? = nil, type: String? = nil) {
            self.amount = amount
            self.description = description
            self.reference = reference
            self.selected = selected
            self.type = type
        }
    }
}
