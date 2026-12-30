import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String
        @Named("lastName")
        public var lastName: String
        public var infix: String?

        public init(firstName: String, lastName: String, infix: String? = nil) {
            self.firstName = firstName
            self.lastName = lastName
            self.infix = infix
        }
    }
}
