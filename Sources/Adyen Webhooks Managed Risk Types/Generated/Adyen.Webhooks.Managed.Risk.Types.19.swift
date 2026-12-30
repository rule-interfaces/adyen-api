import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Managed.Risk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SettlementDelayConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("paymentMethod")
        public var paymentMethod: String
        @Named("settlementDelay")
        public var settlementDelay: Int32

        public init(paymentMethod: String, settlementDelay: Int32) {
            self.paymentMethod = paymentMethod
            self.settlementDelay = settlementDelay
        }
    }
}
