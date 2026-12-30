public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxFormSummaryResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Configuration.Summary]

        public init(data: [Adyen.Configuration.Summary]) {
            self.data = data
        }
    }
}
