import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillDeskDetails: Hashable, Sendable, JSON.Coded {
        public var issuer: String
        public var type: Adyen.Checkout.BillDeskDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("sdkData")
        public var sdkData: String?

        public init(issuer: String, type: Adyen.Checkout.BillDeskDetails.TypeValue, checkoutAttemptId: String? = nil, sdkData: String? = nil) {
            self.issuer = issuer
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.sdkData = sdkData
        }
    }
}

extension Adyen.Checkout.BillDeskDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "billdesk_online": .billdeskOnline
            case "billdesk_wallet": .billdeskWallet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billdeskOnline: "billdesk_online"
        case .billdeskWallet: "billdesk_wallet"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.BillDeskDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billdeskOnline
        case billdeskWallet
        case other(String)
    }
}
