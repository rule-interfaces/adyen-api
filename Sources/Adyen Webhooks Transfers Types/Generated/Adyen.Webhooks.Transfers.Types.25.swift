public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UltimatePartyIdentification: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Webhooks.Transfers.Address?
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var email: String?
        @Named("firstName")
        public var firstName: String?
        @Named("fullName")
        public var fullName: String?
        @Named("fundingInstrument")
        public var fundingInstrument: Adyen.Webhooks.Transfers.FundingInstrument?
        @Named("lastName")
        public var lastName: String?
        public var reference: String?
        public var type: Adyen.Webhooks.Transfers.UltimatePartyIdentification.TypeValue?
        public var url: String?

        public init(
            address: Adyen.Webhooks.Transfers.Address? = nil,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            email: String? = nil,
            firstName: String? = nil,
            fullName: String? = nil,
            fundingInstrument: Adyen.Webhooks.Transfers.FundingInstrument? = nil,
            lastName: String? = nil,
            reference: String? = nil,
            type: Adyen.Webhooks.Transfers.UltimatePartyIdentification.TypeValue? = nil,
            url: String? = nil
        ) {
            self.address = address
            self.dateOfBirth = dateOfBirth
            self.email = email
            self.firstName = firstName
            self.fullName = fullName
            self.fundingInstrument = fundingInstrument
            self.lastName = lastName
            self.reference = reference
            self.type = type
            self.url = url
        }
    }
}

extension Adyen.Webhooks.Transfers.UltimatePartyIdentification.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "individual": .individual
            case "organization": .organization
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "individual"
        case .organization: "organization"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transfers.UltimatePartyIdentification {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case organization
        case unknown
        case other(String)
    }
}
