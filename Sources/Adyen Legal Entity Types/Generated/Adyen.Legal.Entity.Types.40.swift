public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermsOfServiceAcceptanceInfo: Hashable, Sendable, JSON.Coded {
        @Named("acceptedBy")
        public var acceptedBy: String?
        @Named("acceptedFor")
        public var acceptedFor: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var type: Adyen.Legal.Entity.TermsOfServiceAcceptanceInfo.TypeValue?
        @Named("validTo")
        public var validTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            acceptedBy: String? = nil,
            acceptedFor: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            type: Adyen.Legal.Entity.TermsOfServiceAcceptanceInfo.TypeValue? = nil,
            validTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.acceptedBy = acceptedBy
            self.acceptedFor = acceptedFor
            self.createdAt = createdAt
            self.id = id
            self.type = type
            self.validTo = validTo
        }
    }
}

extension Adyen.Legal.Entity.TermsOfServiceAcceptanceInfo.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adyenAccount": .adyenAccount
            case "adyenCapital": .adyenCapital
            case "adyenCapitalCashAdvance": .adyenCapitalCashAdvance
            case "adyenCard": .adyenCard
            case "adyenChargeCard": .adyenChargeCard
            case "adyenForPlatformsAdvanced": .adyenForPlatformsAdvanced
            case "adyenForPlatformsManage": .adyenForPlatformsManage
            case "adyenFranchisee": .adyenFranchisee
            case "adyenIssuing": .adyenIssuing
            case "adyenPccr": .adyenPccr
            case "directDebit": .directDebit
            case "kycOnInvite": .kycOnInvite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adyenAccount: "adyenAccount"
        case .adyenCapital: "adyenCapital"
        case .adyenCapitalCashAdvance: "adyenCapitalCashAdvance"
        case .adyenCard: "adyenCard"
        case .adyenChargeCard: "adyenChargeCard"
        case .adyenForPlatformsAdvanced: "adyenForPlatformsAdvanced"
        case .adyenForPlatformsManage: "adyenForPlatformsManage"
        case .adyenFranchisee: "adyenFranchisee"
        case .adyenIssuing: "adyenIssuing"
        case .adyenPccr: "adyenPccr"
        case .directDebit: "directDebit"
        case .kycOnInvite: "kycOnInvite"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.TermsOfServiceAcceptanceInfo {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adyenAccount
        case adyenCapital
        case adyenCapitalCashAdvance
        case adyenCard
        case adyenChargeCard
        case adyenForPlatformsAdvanced
        case adyenForPlatformsManage
        case adyenFranchisee
        case adyenIssuing
        case adyenPccr
        case directDebit
        case kycOnInvite
        case other(String)
    }
}
