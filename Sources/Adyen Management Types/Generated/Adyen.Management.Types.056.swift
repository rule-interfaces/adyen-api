import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name2: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?

        public init(firstName: String? = nil, lastName: String? = nil) {
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}
