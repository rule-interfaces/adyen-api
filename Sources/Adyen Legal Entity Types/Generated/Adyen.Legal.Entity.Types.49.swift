import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxInformation: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var number: String?
        @Named("numberAbsent")
        public var numberAbsent: Bool?
        public var type: String?

        public init(country: String? = nil, number: String? = nil, numberAbsent: Bool? = nil, type: String? = nil) {
            self.country = country
            self.number = number
            self.numberAbsent = numberAbsent
            self.type = type
        }
    }
}
