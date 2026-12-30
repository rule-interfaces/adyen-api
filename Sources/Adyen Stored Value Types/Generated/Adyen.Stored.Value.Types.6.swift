import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Stored.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredValueBalanceMergeResponse: Hashable, Sendable, JSON.Coded {
        @Named("authCode")
        public var authCode: String?
        @Named("currentBalance")
        public var currentBalance: Adyen.Stored.Value.Amount?
        @Named("pspReference")
        public var pspReference: String?
        @Named("refusalReason")
        public var refusalReason: String?
        @Named("resultCode")
        public var resultCode: Adyen.Stored.Value.StoredValueBalanceMergeResponse.ResultCode?
        @Named("thirdPartyRefusalReason")
        public var thirdPartyRefusalReason: String?

        public init(
            authCode: String? = nil,
            currentBalance: Adyen.Stored.Value.Amount? = nil,
            pspReference: String? = nil,
            refusalReason: String? = nil,
            resultCode: Adyen.Stored.Value.StoredValueBalanceMergeResponse.ResultCode? = nil,
            thirdPartyRefusalReason: String? = nil
        ) {
            self.authCode = authCode
            self.currentBalance = currentBalance
            self.pspReference = pspReference
            self.refusalReason = refusalReason
            self.resultCode = resultCode
            self.thirdPartyRefusalReason = thirdPartyRefusalReason
        }
    }
}

extension Adyen.Stored.Value.StoredValueBalanceMergeResponse.ResultCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Success": .success
            case "Refused": .refused
            case "Error": .error
            case "NotEnoughBalance": .notEnoughBalance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "Success"
        case .refused: "Refused"
        case .error: "Error"
        case .notEnoughBalance: "NotEnoughBalance"
        case .other(let value): value
        }
    }
}

extension Adyen.Stored.Value.StoredValueBalanceMergeResponse {
    public enum ResultCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case refused
        case error
        case notEnoughBalance
        case other(String)
    }
}
