public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMandatesResponse: Hashable, Sendable, JSON.Coded {
        public var link: Adyen.Configuration.Link
        public var mandates: [Adyen.Configuration.Mandate]

        public init(link: Adyen.Configuration.Link, mandates: [Adyen.Configuration.Mandate]) {
            self.link = link
            self.mandates = mandates
        }
    }
}
