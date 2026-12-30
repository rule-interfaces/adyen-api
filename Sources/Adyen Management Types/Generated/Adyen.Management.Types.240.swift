import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PixResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("allowPayByBank")
        public var allowPayByBank: Bool?
        @Named("allowRecurring")
        public var allowRecurring: Bool?

        public init(allowPayByBank: Bool? = nil, allowRecurring: Bool? = nil) {
            self.allowPayByBank = allowPayByBank
            self.allowRecurring = allowRecurring
        }
    }
}
