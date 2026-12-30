import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Financier: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Legal.Entity.Amount
        @Named("firstName")
        public var firstName: String
        @Named("lastName")
        public var lastName: String
        public var location: String

        public init(amount: Adyen.Legal.Entity.Amount, firstName: String, lastName: String, location: String) {
            self.amount = amount
            self.firstName = firstName
            self.lastName = lastName
            self.location = location
        }
    }
}
