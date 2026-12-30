import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDS2Result: Hashable, Sendable, JSON.Coded {
        @Named("authenticationValue")
        public var authenticationValue: String?
        @Named("cavvAlgorithm")
        public var cavvAlgorithm: String?
        @Named("challengeCancel")
        public var challengeCancel: Adyen.Checkout.ThreeDS2Result.ChallengeCancel?
        @Named("dsTransID")
        public var dsTransId: String?
        public var eci: String?
        @Named("exemptionIndicator")
        public var exemptionIndicator: Adyen.Checkout.ThreeDS2Result.ExemptionIndicator?
        @Named("messageVersion")
        public var messageVersion: String?
        @Named("riskScore")
        public var riskScore: String?
        @Named("threeDSRequestorChallengeInd")
        public var threeDsRequestorChallengeInd: Adyen.Checkout.ThreeDS2Result.ThreeDSRequestorChallengeInd?
        @Named("threeDSServerTransID")
        public var threeDsServerTransId: String?
        public var timestamp: String?
        @Named("transStatus")
        public var transStatus: String?
        @Named("transStatusReason")
        public var transStatusReason: String?
        @Named("whiteListStatus")
        public var whiteListStatus: String?

        public init(
            authenticationValue: String? = nil,
            cavvAlgorithm: String? = nil,
            challengeCancel: Adyen.Checkout.ThreeDS2Result.ChallengeCancel? = nil,
            dsTransId: String? = nil,
            eci: String? = nil,
            exemptionIndicator: Adyen.Checkout.ThreeDS2Result.ExemptionIndicator? = nil,
            messageVersion: String? = nil,
            riskScore: String? = nil,
            threeDsRequestorChallengeInd: Adyen.Checkout.ThreeDS2Result.ThreeDSRequestorChallengeInd? = nil,
            threeDsServerTransId: String? = nil,
            timestamp: String? = nil,
            transStatus: String? = nil,
            transStatusReason: String? = nil,
            whiteListStatus: String? = nil
        ) {
            self.authenticationValue = authenticationValue
            self.cavvAlgorithm = cavvAlgorithm
            self.challengeCancel = challengeCancel
            self.dsTransId = dsTransId
            self.eci = eci
            self.exemptionIndicator = exemptionIndicator
            self.messageVersion = messageVersion
            self.riskScore = riskScore
            self.threeDsRequestorChallengeInd = threeDsRequestorChallengeInd
            self.threeDsServerTransId = threeDsServerTransId
            self.timestamp = timestamp
            self.transStatus = transStatus
            self.transStatusReason = transStatusReason
            self.whiteListStatus = whiteListStatus
        }
    }
}

extension Adyen.Checkout.ThreeDS2Result.ChallengeCancel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            case "05": ._05
            case "06": ._06
            case "07": ._07
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._02: "02"
        case ._03: "03"
        case ._04: "04"
        case ._05: "05"
        case ._06: "06"
        case ._07: "07"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDS2Result.ExemptionIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lowValue": .lowValue
            case "secureCorporate": .secureCorporate
            case "trustedBeneficiary": .trustedBeneficiary
            case "transactionRiskAnalysis": .transactionRiskAnalysis
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lowValue: "lowValue"
        case .secureCorporate: "secureCorporate"
        case .trustedBeneficiary: "trustedBeneficiary"
        case .transactionRiskAnalysis: "transactionRiskAnalysis"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDS2Result.ThreeDSRequestorChallengeInd {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            case "05": ._05
            case "06": ._06
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._02: "02"
        case ._03: "03"
        case ._04: "04"
        case ._05: "05"
        case ._06: "06"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDS2Result {
    public enum ChallengeCancel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case _05
        case _06
        case _07
        case other(String)
    }
}

extension Adyen.Checkout.ThreeDS2Result {
    public enum ExemptionIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lowValue
        case secureCorporate
        case trustedBeneficiary
        case transactionRiskAnalysis
        case other(String)
    }
}

extension Adyen.Checkout.ThreeDS2Result {
    public enum ThreeDSRequestorChallengeInd: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case _05
        case _06
        case other(String)
    }
}
