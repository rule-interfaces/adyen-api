public import JSON
public import JSON_Macros

extension Adyen.A2A {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentDetailsResponse: Hashable, Sendable, JSON.Coded {
        public var details: Adyen.A2A.PaymentDetails
        public var token: String

        public init(details: Adyen.A2A.PaymentDetails, token: String) {
            self.details = details
            self.token = token
        }
    }
}
