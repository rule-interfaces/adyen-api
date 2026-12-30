public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalDate: Hashable, Sendable, JSON.Coded {
        public var month: Int32?
        public var year: Int32?

        public init(month: Int32? = nil, year: Int32? = nil) {
            self.month = month
            self.year = year
        }
    }
}
