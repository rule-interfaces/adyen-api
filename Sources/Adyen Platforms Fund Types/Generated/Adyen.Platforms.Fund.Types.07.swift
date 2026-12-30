import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Fund {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutAccountHolderResponse: Hashable, Sendable, JSON.Coded {
        @Named("bankAccountUUID")
        public var bankAccountUuid: String?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Platforms.Fund.ErrorFieldType]?
        @Named("merchantReference")
        public var merchantReference: String?
        @Named("payoutSpeed")
        public var payoutSpeed: Adyen.Platforms.Fund.PayoutAccountHolderResponse.PayoutSpeed?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?

        public init(
            bankAccountUuid: String? = nil,
            invalidFields: [Adyen.Platforms.Fund.ErrorFieldType]? = nil,
            merchantReference: String? = nil,
            payoutSpeed: Adyen.Platforms.Fund.PayoutAccountHolderResponse.PayoutSpeed? = nil,
            pspReference: String? = nil,
            resultCode: String? = nil
        ) {
            self.bankAccountUuid = bankAccountUuid
            self.invalidFields = invalidFields
            self.merchantReference = merchantReference
            self.payoutSpeed = payoutSpeed
            self.pspReference = pspReference
            self.resultCode = resultCode
        }
    }
}

extension Adyen.Platforms.Fund.PayoutAccountHolderResponse.PayoutSpeed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INSTANT": .instant
            case "SAME_DAY": .sameDay
            case "STANDARD": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instant: "INSTANT"
        case .sameDay: "SAME_DAY"
        case .standard: "STANDARD"
        case .other(let value): value
        }
    }
}

extension Adyen.Platforms.Fund.PayoutAccountHolderResponse {
    public enum PayoutSpeed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instant
        case sameDay
        case standard
        case other(String)
    }
}
