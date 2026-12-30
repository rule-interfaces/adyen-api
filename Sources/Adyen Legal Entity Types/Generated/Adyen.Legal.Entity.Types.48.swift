public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Support: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var phone: Adyen.Legal.Entity.PhoneNumber?

        public init(email: String? = nil, phone: Adyen.Legal.Entity.PhoneNumber? = nil) {
            self.email = email
            self.phone = phone
        }
    }
}
