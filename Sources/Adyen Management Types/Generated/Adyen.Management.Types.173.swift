import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingEntity: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Management.Address?
        public var email: String?
        public var id: String?
        public var name: String?
        @Named("taxId")
        public var taxId: String?

        public init(address: Adyen.Management.Address? = nil, email: String? = nil, id: String? = nil, name: String? = nil, taxId: String? = nil) {
            self.address = address
            self.email = email
            self.id = id
            self.name = name
            self.taxId = taxId
        }
    }
}
