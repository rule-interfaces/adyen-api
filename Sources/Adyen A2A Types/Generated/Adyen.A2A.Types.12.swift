import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.A2A {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolder: Hashable, Sendable, JSON.Coded {
        @Named("fullName")
        public var fullName: String

        public init(fullName: String) {
            self.fullName = fullName
        }
    }
}
