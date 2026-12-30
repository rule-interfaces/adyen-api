import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionResultResponse: Hashable, Sendable, JSON.Coded {
        @Named("additionalData")
        public var additionalData: [String: String]?
        public var id: String?
        public var payments: [Adyen.Checkout.Payment]?
        public var reference: String?
        public var status: Adyen.Checkout.SessionResultResponse.Status?

        public init(
            additionalData: [String: String]? = nil,
            id: String? = nil,
            payments: [Adyen.Checkout.Payment]? = nil,
            reference: String? = nil,
            status: Adyen.Checkout.SessionResultResponse.Status? = nil
        ) {
            self.additionalData = additionalData
            self.id = id
            self.payments = payments
            self.reference = reference
            self.status = status
        }
    }
}

extension Adyen.Checkout.SessionResultResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "canceled": .canceled
            case "completed": .completed
            case "expired": .expired
            case "paymentPending": .paymentPending
            case "refused": .refused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .canceled: "canceled"
        case .completed: "completed"
        case .expired: "expired"
        case .paymentPending: "paymentPending"
        case .refused: "refused"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.SessionResultResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case canceled
        case completed
        case expired
        case paymentPending
        case refused
        case other(String)
    }
}
