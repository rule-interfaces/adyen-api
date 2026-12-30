import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Payments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String?
        @Named("fullName")
        public var fullName: String?
        public var infix: String?
        @Named("lastName")
        public var lastName: String?

        public init(firstName: String? = nil, fullName: String? = nil, infix: String? = nil, lastName: String? = nil) {
            self.firstName = firstName
            self.fullName = fullName
            self.infix = infix
            self.lastName = lastName
        }
    }
}
