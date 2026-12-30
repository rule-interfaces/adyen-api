import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contact: Hashable, Sendable, JSON.Coded {
        public var email: String?
        @Named("firstName")
        public var firstName: String?
        public var infix: String?
        @Named("lastName")
        public var lastName: String?
        @Named("phoneNumber")
        public var phoneNumber: String?

        public init(email: String? = nil, firstName: String? = nil, infix: String? = nil, lastName: String? = nil, phoneNumber: String? = nil) {
            self.email = email
            self.firstName = firstName
            self.infix = infix
            self.lastName = lastName
            self.phoneNumber = phoneNumber
        }
    }
}
