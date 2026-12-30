import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecurringTopUpsResult: Hashable, Sendable, JSON.Coded {
        public var link: Adyen.Configuration.Link
        @Named("recurringTopUps")
        public var recurringTopUps: [Adyen.Configuration.RecurringTopUp]

        public init(link: Adyen.Configuration.Link, recurringTopUps: [Adyen.Configuration.RecurringTopUp]) {
            self.link = link
            self.recurringTopUps = recurringTopUps
        }
    }
}
