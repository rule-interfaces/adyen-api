public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestWebhookResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Management.TestOutput]?

        public init(data: [Adyen.Management.TestOutput]? = nil) {
            self.data = data
        }
    }
}
