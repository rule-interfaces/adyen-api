import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationNotificationData: Hashable, Sendable, JSON.Coded {
        public var authentication: Adyen.Webhooks.Authentication.AuthenticationInfo
        public var id: String
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String
        public var purchase: Adyen.Webhooks.Authentication.PurchaseInfo
        public var status: Adyen.Webhooks.Authentication.AuthenticationNotificationData.Status
        @Named("balancePlatform")
        public var balancePlatform: String?

        public init(
            authentication: Adyen.Webhooks.Authentication.AuthenticationInfo,
            id: String,
            paymentInstrumentId: String,
            purchase: Adyen.Webhooks.Authentication.PurchaseInfo,
            status: Adyen.Webhooks.Authentication.AuthenticationNotificationData.Status,
            balancePlatform: String? = nil
        ) {
            self.authentication = authentication
            self.id = id
            self.paymentInstrumentId = paymentInstrumentId
            self.purchase = purchase
            self.status = status
            self.balancePlatform = balancePlatform
        }
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationNotificationData.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authenticated": .authenticated
            case "rejected": .rejected
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticated: "authenticated"
        case .rejected: "rejected"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationNotificationData {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticated
        case rejected
        case error
        case other(String)
    }
}
