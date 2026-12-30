public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodIssuer: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var disabled: Bool?

        public init(id: String, name: String, disabled: Bool? = nil) {
            self.id = id
            self.name = name
            self.disabled = disabled
        }
    }
}
