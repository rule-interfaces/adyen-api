import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumber: Hashable, Sendable, JSON.Coded {
        public var number: String
        @Named("phoneCountryCode")
        public var phoneCountryCode: String?
        public var type: String?

        public init(number: String, phoneCountryCode: String? = nil, type: String? = nil) {
            self.number = number
            self.phoneCountryCode = phoneCountryCode
            self.type = type
        }
    }
}
