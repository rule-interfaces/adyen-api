import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentValidationsNameResultRawResponse: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String?
        @Named("fullName")
        public var fullName: String?
        @Named("lastName")
        public var lastName: String?
        @Named("middleName")
        public var middleName: String?
        public var status: String?

        public init(firstName: String? = nil, fullName: String? = nil, lastName: String? = nil, middleName: String? = nil, status: String? = nil) {
            self.firstName = firstName
            self.fullName = fullName
            self.lastName = lastName
            self.middleName = middleName
            self.status = status
        }
    }
}
