import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DonationPaymentResponse: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount?
        @Named("donationAccount")
        public var donationAccount: String?
        public var id: String?
        @Named("merchantAccount")
        public var merchantAccount: String?
        public var payment: Adyen.Checkout.PaymentResponse?
        public var reference: String?
        public var status: Adyen.Checkout.DonationPaymentResponse.Status?

        @inline(never)
        public init(
            amount: Adyen.Checkout.Amount? = nil,
            donationAccount: String? = nil,
            id: String? = nil,
            merchantAccount: String? = nil,
            payment: Adyen.Checkout.PaymentResponse? = nil,
            reference: String? = nil,
            status: Adyen.Checkout.DonationPaymentResponse.Status? = nil
        ) {
            self.amount = amount
            self.donationAccount = donationAccount
            self.id = id
            self.merchantAccount = merchantAccount
            self.payment = payment
            self.reference = reference
            self.status = status
        }
    }
}

extension Adyen.Checkout.DonationPaymentResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "pending": .pending
            case "refused": .refused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .pending: "pending"
        case .refused: "refused"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.DonationPaymentResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case pending
        case refused
        case other(String)
    }
}
