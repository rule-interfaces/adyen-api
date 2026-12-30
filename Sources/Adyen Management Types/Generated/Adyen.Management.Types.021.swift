public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var installments: Int64?
        public var name: String?
        public var quantity: Int32?

        public init(id: String? = nil, installments: Int64? = nil, name: String? = nil, quantity: Int32? = nil) {
            self.id = id
            self.installments = installments
            self.name = name
            self.quantity = quantity
        }
    }
}
