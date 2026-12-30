import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureData: Hashable, Sendable, JSON.Coded {
        @Named("authenticationResponse")
        public var authenticationResponse: Adyen.Checkout.ThreeDSecureData.AuthenticationResponse?
        public var cavv: IETF.RFC.`4648`.Base64.Bytes?
        @Named("cavvAlgorithm")
        public var cavvAlgorithm: String?
        @Named("challengeCancel")
        public var challengeCancel: Adyen.Checkout.ThreeDSecureData.ChallengeCancel?
        @Named("directoryResponse")
        public var directoryResponse: Adyen.Checkout.ThreeDSecureData.DirectoryResponse?
        @Named("dsTransID")
        public var dsTransId: String?
        public var eci: String?
        @Named("riskScore")
        public var riskScore: String?
        @Named("threeDSVersion")
        public var threeDsVersion: String?
        @Named("tokenAuthenticationVerificationValue")
        public var tokenAuthenticationVerificationValue: IETF.RFC.`4648`.Base64.Bytes?
        @Named("transStatusReason")
        public var transStatusReason: String?
        public var xid: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            authenticationResponse: Adyen.Checkout.ThreeDSecureData.AuthenticationResponse? = nil,
            cavv: IETF.RFC.`4648`.Base64.Bytes? = nil,
            cavvAlgorithm: String? = nil,
            challengeCancel: Adyen.Checkout.ThreeDSecureData.ChallengeCancel? = nil,
            directoryResponse: Adyen.Checkout.ThreeDSecureData.DirectoryResponse? = nil,
            dsTransId: String? = nil,
            eci: String? = nil,
            riskScore: String? = nil,
            threeDsVersion: String? = nil,
            tokenAuthenticationVerificationValue: IETF.RFC.`4648`.Base64.Bytes? = nil,
            transStatusReason: String? = nil,
            xid: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.authenticationResponse = authenticationResponse
            self.cavv = cavv
            self.cavvAlgorithm = cavvAlgorithm
            self.challengeCancel = challengeCancel
            self.directoryResponse = directoryResponse
            self.dsTransId = dsTransId
            self.eci = eci
            self.riskScore = riskScore
            self.threeDsVersion = threeDsVersion
            self.tokenAuthenticationVerificationValue = tokenAuthenticationVerificationValue
            self.transStatusReason = transStatusReason
            self.xid = xid
        }
    }
}

extension Adyen.Checkout.ThreeDSecureData.AuthenticationResponse {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Y": .y
            case "N": .n
            case "U": .u
            case "A": .a
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .y: "Y"
        case .n: "N"
        case .u: "U"
        case .a: "A"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDSecureData.ChallengeCancel {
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

extension Adyen.Checkout.ThreeDSecureData.DirectoryResponse {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "C": .c
            case "D": .d
            case "I": .i
            case "N": .n
            case "R": .r
            case "U": .u
            case "Y": .y
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .c: "C"
        case .d: "D"
        case .i: "I"
        case .n: "N"
        case .r: "R"
        case .u: "U"
        case .y: "Y"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDSecureData {
    public enum AuthenticationResponse: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case y
        case n
        case u
        case a
        case other(String)
    }
}

extension Adyen.Checkout.ThreeDSecureData {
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

extension Adyen.Checkout.ThreeDSecureData {
    public enum DirectoryResponse: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case c
        case d
        case i
        case n
        case r
        case u
        case y
        case other(String)
    }
}

extension Adyen.Checkout.ThreeDSecureData: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "authenticationResponse": authenticationResponse as Any,
                "cavv": cavv.map { _ in "hidden" } as Any,
                "cavvAlgorithm": cavvAlgorithm as Any,
                "challengeCancel": challengeCancel as Any,
                "directoryResponse": directoryResponse as Any,
                "dsTransId": dsTransId as Any,
                "eci": eci as Any,
                "riskScore": riskScore as Any,
                "threeDsVersion": threeDsVersion as Any,
                "tokenAuthenticationVerificationValue": tokenAuthenticationVerificationValue.map { _ in "hidden" } as Any,
                "transStatusReason": transStatusReason as Any,
                "xid": xid as Any,
            ],
            displayStyle: .struct
        )
    }
}
