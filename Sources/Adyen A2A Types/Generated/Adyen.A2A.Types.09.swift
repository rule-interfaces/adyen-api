public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.A2A {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentDetails: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.A2A.Amount
        public var counterparty: Adyen.A2A.Counterparty
        public var description: String
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(amount: Adyen.A2A.Amount, counterparty: Adyen.A2A.Counterparty, description: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.amount = amount
            self.counterparty = counterparty
            self.description = description
            self.expiresAt = expiresAt
        }
    }
}
