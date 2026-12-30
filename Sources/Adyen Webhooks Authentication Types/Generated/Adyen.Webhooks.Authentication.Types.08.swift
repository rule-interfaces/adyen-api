public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationInfo: Hashable, Sendable, JSON.Coded {
        @Named("acsTransId")
        public var acsTransId: String
        @Named("challengeIndicator")
        public var challengeIndicator: Adyen.Webhooks.Authentication.AuthenticationInfo.ChallengeIndicator
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("deviceChannel")
        public var deviceChannel: Adyen.Webhooks.Authentication.AuthenticationInfo.DeviceChannel
        @Named("dsTransID")
        public var dsTransId: String
        @Named("inPSD2Scope")
        public var inPsd2Scope: Bool
        @Named("messageCategory")
        public var messageCategory: Adyen.Webhooks.Authentication.AuthenticationInfo.MessageCategory
        @Named("messageVersion")
        public var messageVersion: String
        @Named("threeDSServerTransID")
        public var threeDsServerTransId: String
        @Named("transStatus")
        public var transStatus: Adyen.Webhooks.Authentication.AuthenticationInfo.TransStatus
        public var type: Adyen.Webhooks.Authentication.AuthenticationInfo.TypeValue
        public var challenge: Adyen.Webhooks.Authentication.ChallengeInfo?
        @Named("exemptionIndicator")
        public var exemptionIndicator: Adyen.Webhooks.Authentication.AuthenticationInfo.ExemptionIndicator?
        @Named("riskScore")
        public var riskScore: Int32?
        @Named("transStatusReason")
        public var transStatusReason: Adyen.Webhooks.Authentication.AuthenticationInfo.TransStatusReason?

        public init(
            acsTransId: String,
            challengeIndicator: Adyen.Webhooks.Authentication.AuthenticationInfo.ChallengeIndicator,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deviceChannel: Adyen.Webhooks.Authentication.AuthenticationInfo.DeviceChannel,
            dsTransId: String,
            inPsd2Scope: Bool,
            messageCategory: Adyen.Webhooks.Authentication.AuthenticationInfo.MessageCategory,
            messageVersion: String,
            threeDsServerTransId: String,
            transStatus: Adyen.Webhooks.Authentication.AuthenticationInfo.TransStatus,
            type: Adyen.Webhooks.Authentication.AuthenticationInfo.TypeValue,
            challenge: Adyen.Webhooks.Authentication.ChallengeInfo? = nil,
            exemptionIndicator: Adyen.Webhooks.Authentication.AuthenticationInfo.ExemptionIndicator? = nil,
            riskScore: Int32? = nil,
            transStatusReason: Adyen.Webhooks.Authentication.AuthenticationInfo.TransStatusReason? = nil
        ) {
            self.acsTransId = acsTransId
            self.challengeIndicator = challengeIndicator
            self.createdAt = createdAt
            self.deviceChannel = deviceChannel
            self.dsTransId = dsTransId
            self.inPsd2Scope = inPsd2Scope
            self.messageCategory = messageCategory
            self.messageVersion = messageVersion
            self.threeDsServerTransId = threeDsServerTransId
            self.transStatus = transStatus
            self.type = type
            self.challenge = challenge
            self.exemptionIndicator = exemptionIndicator
            self.riskScore = riskScore
            self.transStatusReason = transStatusReason
        }
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationInfo.ChallengeIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            case "05": ._05
            case "07": ._07
            case "08": ._08
            case "09": ._09
            case "80": ._80
            case "82": ._82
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
        case ._07: "07"
        case ._08: "08"
        case ._09: "09"
        case ._80: "80"
        case ._82: "82"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationInfo.DeviceChannel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "browser": .browser
            case "ThreeDSRequestorInitiated": .threeDsRequestorInitiated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .browser: "browser"
        case .threeDsRequestorInitiated: "ThreeDSRequestorInitiated"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationInfo.ExemptionIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lowValue": .lowValue
            case "secureCorporate": .secureCorporate
            case "trustedBeneficiary": .trustedBeneficiary
            case "transactionRiskAnalysis": .transactionRiskAnalysis
            case "acquirerExemption": .acquirerExemption
            case "noExemptionApplied": .noExemptionApplied
            case "visaDAFExemption": .visaDafExemption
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
        case .acquirerExemption: "acquirerExemption"
        case .noExemptionApplied: "noExemptionApplied"
        case .visaDafExemption: "visaDAFExemption"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationInfo.MessageCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payment": .payment
            case "nonPayment": .nonPayment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payment: "payment"
        case .nonPayment: "nonPayment"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationInfo.TransStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Y": .y
            case "N": .n
            case "R": .r
            case "I": .i
            case "U": .u
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .y: "Y"
        case .n: "N"
        case .r: "R"
        case .i: "I"
        case .u: "U"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationInfo.TransStatusReason {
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
            case "08": ._08
            case "09": ._09
            case "10": ._10
            case "11": ._11
            case "12": ._12
            case "13": ._13
            case "14": ._14
            case "15": ._15
            case "16": ._16
            case "17": ._17
            case "18": ._18
            case "19": ._19
            case "20": ._20
            case "21": ._21
            case "22": ._22
            case "23": ._23
            case "24": ._24
            case "25": ._25
            case "26": ._26
            case "80": ._80
            case "81": ._81
            case "82": ._82
            case "83": ._83
            case "84": ._84
            case "85": ._85
            case "86": ._86
            case "87": ._87
            case "88": ._88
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
        case ._08: "08"
        case ._09: "09"
        case ._10: "10"
        case ._11: "11"
        case ._12: "12"
        case ._13: "13"
        case ._14: "14"
        case ._15: "15"
        case ._16: "16"
        case ._17: "17"
        case ._18: "18"
        case ._19: "19"
        case ._20: "20"
        case ._21: "21"
        case ._22: "22"
        case ._23: "23"
        case ._24: "24"
        case ._25: "25"
        case ._26: "26"
        case ._80: "80"
        case ._81: "81"
        case ._82: "82"
        case ._83: "83"
        case ._84: "84"
        case ._85: "85"
        case ._86: "86"
        case ._87: "87"
        case ._88: "88"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationInfo.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "frictionless": .frictionless
            case "challenge": .challenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .frictionless: "frictionless"
        case .challenge: "challenge"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationInfo {
    public enum ChallengeIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case _05
        case _07
        case _08
        case _09
        case _80
        case _82
        case other(String)
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationInfo {
    public enum DeviceChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case browser
        case threeDsRequestorInitiated
        case other(String)
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationInfo {
    public enum ExemptionIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lowValue
        case secureCorporate
        case trustedBeneficiary
        case transactionRiskAnalysis
        case acquirerExemption
        case noExemptionApplied
        case visaDafExemption
        case other(String)
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationInfo {
    public enum MessageCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payment
        case nonPayment
        case other(String)
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationInfo {
    public enum TransStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case y
        case n
        case r
        case i
        case u
        case other(String)
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationInfo {
    public enum TransStatusReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case _05
        case _06
        case _07
        case _08
        case _09
        case _10
        case _11
        case _12
        case _13
        case _14
        case _15
        case _16
        case _17
        case _18
        case _19
        case _20
        case _21
        case _22
        case _23
        case _24
        case _25
        case _26
        case _80
        case _81
        case _82
        case _83
        case _84
        case _85
        case _86
        case _87
        case _88
        case other(String)
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationInfo {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case frictionless
        case challenge
        case other(String)
    }
}
