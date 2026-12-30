public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CounterpartyBankRestriction: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: [Adyen.Configuration.BankIdentification]?

        public init(operation: String, value: [Adyen.Configuration.BankIdentification]? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}
