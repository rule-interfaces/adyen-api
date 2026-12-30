public import JSON
public import JSON_Macros

extension Adyen.A2A {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmPaymentResponse: Hashable, Sendable, JSON.Coded {
        public var links: Adyen.A2A.Links

        public init(links: Adyen.A2A.Links) {
            self.links = links
        }
    }
}
