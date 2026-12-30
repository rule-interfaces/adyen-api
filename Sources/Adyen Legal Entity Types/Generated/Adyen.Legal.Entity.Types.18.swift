import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CalculateTermsOfServiceStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("termsOfServiceTypes")
        public var termsOfServiceTypes: [Adyen.Legal.Entity.CalculateTermsOfServiceStatusResponse.TermsOfServiceTypes]?

        public init(termsOfServiceTypes: [Adyen.Legal.Entity.CalculateTermsOfServiceStatusResponse.TermsOfServiceTypes]? = nil) {
            self.termsOfServiceTypes = termsOfServiceTypes
        }
    }
}

extension Adyen.Legal.Entity.CalculateTermsOfServiceStatusResponse.TermsOfServiceTypes {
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

extension Adyen.Legal.Entity.CalculateTermsOfServiceStatusResponse {
    public enum TermsOfServiceTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
