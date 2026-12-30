public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentValidationsNameRequest: Hashable, Sendable, JSON.Coded {
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}
