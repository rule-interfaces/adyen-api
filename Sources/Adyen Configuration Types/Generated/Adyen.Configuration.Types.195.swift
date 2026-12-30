import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneInfo: Hashable, Sendable, JSON.Coded {
        @Named("hashedNumber")
        public var hashedNumber: String?
        @Named("lastFourDigits")
        public var lastFourDigits: String?
        public var number: String?

        public init(hashedNumber: String? = nil, lastFourDigits: String? = nil, number: String? = nil) {
            self.hashedNumber = hashedNumber
            self.lastFourDigits = lastFourDigits
            self.number = number
        }
    }
}
