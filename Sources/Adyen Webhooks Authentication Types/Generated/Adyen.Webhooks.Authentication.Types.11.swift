public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChallengeInfo: Hashable, Sendable, JSON.Coded {
        public var flow: Adyen.Webhooks.Authentication.ChallengeInfo.Flow
        @Named("lastInteraction")
        public var lastInteraction: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("challengeCancel")
        public var challengeCancel: Adyen.Webhooks.Authentication.ChallengeInfo.ChallengeCancel?
        @Named("phoneNumber")
        public var phoneNumber: String?
        public var resends: Int32?
        public var retries: Int32?

        public init(
            flow: Adyen.Webhooks.Authentication.ChallengeInfo.Flow,
            lastInteraction: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            challengeCancel: Adyen.Webhooks.Authentication.ChallengeInfo.ChallengeCancel? = nil,
            phoneNumber: String? = nil,
            resends: Int32? = nil,
            retries: Int32? = nil
        ) {
            self.flow = flow
            self.lastInteraction = lastInteraction
            self.challengeCancel = challengeCancel
            self.phoneNumber = phoneNumber
            self.resends = resends
            self.retries = retries
        }
    }
}

extension Adyen.Webhooks.Authentication.ChallengeInfo.ChallengeCancel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "00": ._00
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            case "05": ._05
            case "06": ._06
            case "07": ._07
            case "08": ._08
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._00: "00"
        case ._01: "01"
        case ._02: "02"
        case ._03: "03"
        case ._04: "04"
        case ._05: "05"
        case ._06: "06"
        case ._07: "07"
        case ._08: "08"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Authentication.ChallengeInfo.Flow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PWD_OTP_PHONE_FL": .pwdOtpPhoneFl
            case "PWD_OTP_EMAIL_FL": .pwdOtpEmailFl
            case "OOB_TRIGGER_FL": .oobTriggerFl
            case "OTP_PHONE_FL": .otpPhoneFl
            case "PASSKEY_TRIGGER_FL": .passkeyTriggerFl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pwdOtpPhoneFl: "PWD_OTP_PHONE_FL"
        case .pwdOtpEmailFl: "PWD_OTP_EMAIL_FL"
        case .oobTriggerFl: "OOB_TRIGGER_FL"
        case .otpPhoneFl: "OTP_PHONE_FL"
        case .passkeyTriggerFl: "PASSKEY_TRIGGER_FL"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Authentication.ChallengeInfo {
    public enum ChallengeCancel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _00
        case _01
        case _02
        case _03
        case _04
        case _05
        case _06
        case _07
        case _08
        case other(String)
    }
}

extension Adyen.Webhooks.Authentication.ChallengeInfo {
    public enum Flow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pwdOtpPhoneFl
        case pwdOtpEmailFl
        case oobTriggerFl
        case otpPhoneFl
        case passkeyTriggerFl
        case other(String)
    }
}
