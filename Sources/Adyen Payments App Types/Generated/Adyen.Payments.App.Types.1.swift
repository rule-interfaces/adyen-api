import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payments.App {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsAppResponse: Hashable, Sendable, JSON.Coded {
        @Named("paymentsApps")
        public var paymentsApps: [Adyen.Payments.App.PaymentsAppDto]

        public init(paymentsApps: [Adyen.Payments.App.PaymentsAppDto]) {
            self.paymentsApps = paymentsApps
        }
    }
}
