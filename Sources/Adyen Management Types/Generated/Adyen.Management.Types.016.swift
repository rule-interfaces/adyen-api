public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingLocation: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Management.Address?
        public var contact: Adyen.Management.Contact?
        public var id: String?
        public var name: String?

        public init(address: Adyen.Management.Address? = nil, contact: Adyen.Management.Contact? = nil, id: String? = nil, name: String? = nil) {
            self.address = address
            self.contact = contact
            self.id = id
            self.name = name
        }
    }
}
