public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceOfFunds: Hashable, Sendable, JSON.Coded {
        @Named("adyenProcessedFunds")
        public var adyenProcessedFunds: Bool
        public var amount: Adyen.Legal.Entity.Amount?
        @Named("assetMonthsHeld")
        public var assetMonthsHeld: Int32?
        @Named("cryptocurrencyExchange")
        public var cryptocurrencyExchange: String?
        @Named("dateOfFundsReceived")
        public var dateOfFundsReceived: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dateOfSourceEvent")
        public var dateOfSourceEvent: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var description: String?
        public var financiers: [Adyen.Legal.Entity.Financier]?
        @Named("originatorLegalEntityId")
        public var originatorLegalEntityId: String?
        public var purpose: String?
        public var relationship: String?
        public var type: Adyen.Legal.Entity.SourceOfFunds.TypeValue?
        public var website: String?

        public init(
            adyenProcessedFunds: Bool,
            amount: Adyen.Legal.Entity.Amount? = nil,
            assetMonthsHeld: Int32? = nil,
            cryptocurrencyExchange: String? = nil,
            dateOfFundsReceived: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateOfSourceEvent: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            description: String? = nil,
            financiers: [Adyen.Legal.Entity.Financier]? = nil,
            originatorLegalEntityId: String? = nil,
            purpose: String? = nil,
            relationship: String? = nil,
            type: Adyen.Legal.Entity.SourceOfFunds.TypeValue? = nil,
            website: String? = nil
        ) {
            self.adyenProcessedFunds = adyenProcessedFunds
            self.amount = amount
            self.assetMonthsHeld = assetMonthsHeld
            self.cryptocurrencyExchange = cryptocurrencyExchange
            self.dateOfFundsReceived = dateOfFundsReceived
            self.dateOfSourceEvent = dateOfSourceEvent
            self.description = description
            self.financiers = financiers
            self.originatorLegalEntityId = originatorLegalEntityId
            self.purpose = purpose
            self.relationship = relationship
            self.type = type
            self.website = website
        }
    }
}

extension Adyen.Legal.Entity.SourceOfFunds.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "business": .business
            case "employment": .employment
            case "donations": .donations
            case "inheritance": .inheritance
            case "financialAid": .financialAid
            case "rentalIncome": .rentalIncome
            case "dividendIncome": .dividendIncome
            case "royaltyIncome": .royaltyIncome
            case "thirdPartyFunding": .thirdPartyFunding
            case "pensionIncome": .pensionIncome
            case "insuranceSettlement": .insuranceSettlement
            case "cryptocurrencyIncome": .cryptocurrencyIncome
            case "assetSale": .assetSale
            case "loans": .loans
            case "gamblingWinnings": .gamblingWinnings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "business"
        case .employment: "employment"
        case .donations: "donations"
        case .inheritance: "inheritance"
        case .financialAid: "financialAid"
        case .rentalIncome: "rentalIncome"
        case .dividendIncome: "dividendIncome"
        case .royaltyIncome: "royaltyIncome"
        case .thirdPartyFunding: "thirdPartyFunding"
        case .pensionIncome: "pensionIncome"
        case .insuranceSettlement: "insuranceSettlement"
        case .cryptocurrencyIncome: "cryptocurrencyIncome"
        case .assetSale: "assetSale"
        case .loans: "loans"
        case .gamblingWinnings: "gamblingWinnings"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.SourceOfFunds {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case employment
        case donations
        case inheritance
        case financialAid
        case rentalIncome
        case dividendIncome
        case royaltyIncome
        case thirdPartyFunding
        case pensionIncome
        case insuranceSettlement
        case cryptocurrencyIncome
        case assetSale
        case loans
        case gamblingWinnings
        case other(String)
    }
}
