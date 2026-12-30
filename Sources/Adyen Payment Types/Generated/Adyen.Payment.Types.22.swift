import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentResult: Hashable, Sendable, JSON.Coded {
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("authCode")
        public var authCode: String?
        @Named("dccAmount")
        public var dccAmount: Adyen.Payment.Amount?
        @Named("dccSignature")
        public var dccSignature: String?
        @Named("fraudResult")
        public var fraudResult: Adyen.Payment.FraudResult?
        @Named("issuerUrl")
        public var issuerUrl: String?
        public var md: String?
        @Named("paRequest")
        public var paRequest: String?
        @Named("pspReference")
        public var pspReference: String?
        @Named("refusalReason")
        public var refusalReason: String?
        @Named("resultCode")
        public var resultCode: Adyen.Payment.PaymentResult.ResultCode?

        public init(
            additionalData: [String: String]? = nil,
            authCode: String? = nil,
            dccAmount: Adyen.Payment.Amount? = nil,
            dccSignature: String? = nil,
            fraudResult: Adyen.Payment.FraudResult? = nil,
            issuerUrl: String? = nil,
            md: String? = nil,
            paRequest: String? = nil,
            pspReference: String? = nil,
            refusalReason: String? = nil,
            resultCode: Adyen.Payment.PaymentResult.ResultCode? = nil
        ) {
            self.additionalData = additionalData
            self.authCode = authCode
            self.dccAmount = dccAmount
            self.dccSignature = dccSignature
            self.fraudResult = fraudResult
            self.issuerUrl = issuerUrl
            self.md = md
            self.paRequest = paRequest
            self.pspReference = pspReference
            self.refusalReason = refusalReason
            self.resultCode = resultCode
        }
    }
}

extension Adyen.Payment.PaymentResult.ResultCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AuthenticationFinished": .authenticationFinished
            case "AuthenticationNotRequired": .authenticationNotRequired
            case "Authorised": .authorised
            case "Cancelled": .cancelled
            case "ChallengeShopper": .challengeShopper
            case "Error": .error
            case "IdentifyShopper": .identifyShopper
            case "PartiallyAuthorised": .partiallyAuthorised
            case "Pending": .pending
            case "PresentToShopper": .presentToShopper
            case "Received": .received
            case "RedirectShopper": .redirectShopper
            case "Refused": .refused
            case "Success": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticationFinished: "AuthenticationFinished"
        case .authenticationNotRequired: "AuthenticationNotRequired"
        case .authorised: "Authorised"
        case .cancelled: "Cancelled"
        case .challengeShopper: "ChallengeShopper"
        case .error: "Error"
        case .identifyShopper: "IdentifyShopper"
        case .partiallyAuthorised: "PartiallyAuthorised"
        case .pending: "Pending"
        case .presentToShopper: "PresentToShopper"
        case .received: "Received"
        case .redirectShopper: "RedirectShopper"
        case .refused: "Refused"
        case .success: "Success"
        case .other(let value): value
        }
    }
}

extension Adyen.Payment.PaymentResult {
    public enum ResultCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticationFinished
        case authenticationNotRequired
        case authorised
        case cancelled
        case challengeShopper
        case error
        case identifyShopper
        case partiallyAuthorised
        case pending
        case presentToShopper
        case received
        case redirectShopper
        case refused
        case success
        case other(String)
    }
}
