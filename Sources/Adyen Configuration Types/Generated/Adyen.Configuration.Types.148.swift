public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeOfDayRestriction: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: Adyen.Configuration.TimeOfDay?

        public init(operation: String, value: Adyen.Configuration.TimeOfDay? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}
