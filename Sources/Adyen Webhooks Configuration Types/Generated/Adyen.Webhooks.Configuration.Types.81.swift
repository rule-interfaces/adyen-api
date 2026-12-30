import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationError: Hashable, Sendable, JSON.Coded {
        public var capabilities: [Adyen.Webhooks.Configuration.VerificationError.Capabilities]?
        public var code: String?
        public var message: String?
        @Named("remediatingActions")
        public var remediatingActions: [Adyen.Webhooks.Configuration.RemediatingAction]?
        @Named("subErrors")
        public var subErrors: [Adyen.Webhooks.Configuration.VerificationErrorRecursive]?
        public var type: Adyen.Webhooks.Configuration.VerificationError.TypeValue?

        public init(
            capabilities: [Adyen.Webhooks.Configuration.VerificationError.Capabilities]? = nil,
            code: String? = nil,
            message: String? = nil,
            remediatingActions: [Adyen.Webhooks.Configuration.RemediatingAction]? = nil,
            subErrors: [Adyen.Webhooks.Configuration.VerificationErrorRecursive]? = nil,
            type: Adyen.Webhooks.Configuration.VerificationError.TypeValue? = nil
        ) {
            self.capabilities = capabilities
            self.code = code
            self.message = message
            self.remediatingActions = remediatingActions
            self.subErrors = subErrors
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Configuration.VerificationError.Capabilities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "acceptExternalFunding": .acceptExternalFunding
            case "acceptPspFunding": .acceptPspFunding
            case "acceptTransactionInRestrictedCountries": .acceptTransactionInRestrictedCountries
            case "acceptTransactionInRestrictedCountriesCommercial": .acceptTransactionInRestrictedCountriesCommercial
            case "acceptTransactionInRestrictedCountriesConsumer": .acceptTransactionInRestrictedCountriesConsumer
            case "acceptTransactionInRestrictedIndustries": .acceptTransactionInRestrictedIndustries
            case "acceptTransactionInRestrictedIndustriesCommercial": .acceptTransactionInRestrictedIndustriesCommercial
            case "acceptTransactionInRestrictedIndustriesConsumer": .acceptTransactionInRestrictedIndustriesConsumer
            case "acquiring": .acquiring
            case "atmWithdrawal": .atmWithdrawal
            case "atmWithdrawalCommercial": .atmWithdrawalCommercial
            case "atmWithdrawalConsumer": .atmWithdrawalConsumer
            case "atmWithdrawalInRestrictedCountries": .atmWithdrawalInRestrictedCountries
            case "atmWithdrawalInRestrictedCountriesCommercial": .atmWithdrawalInRestrictedCountriesCommercial
            case "atmWithdrawalInRestrictedCountriesConsumer": .atmWithdrawalInRestrictedCountriesConsumer
            case "authorisedPaymentInstrumentUser": .authorisedPaymentInstrumentUser
            case "getGrantOffers": .getGrantOffers
            case "issueBankAccount": .issueBankAccount
            case "issueCard": .issueCard
            case "issueCardCommercial": .issueCardCommercial
            case "issueCardConsumer": .issueCardConsumer
            case "issueChargeCard": .issueChargeCard
            case "issueChargeCardCommercial": .issueChargeCardCommercial
            case "issueCreditLimit": .issueCreditLimit
            case "localAcceptance": .localAcceptance
            case "payout": .payout
            case "payoutToTransferInstrument": .payoutToTransferInstrument
            case "processing": .processing
            case "receiveFromBalanceAccount": .receiveFromBalanceAccount
            case "receiveFromPlatformPayments": .receiveFromPlatformPayments
            case "receiveFromThirdParty": .receiveFromThirdParty
            case "receiveFromTransferInstrument": .receiveFromTransferInstrument
            case "receiveGrants": .receiveGrants
            case "receivePayments": .receivePayments
            case "sendToBalanceAccount": .sendToBalanceAccount
            case "sendToThirdParty": .sendToThirdParty
            case "sendToTransferInstrument": .sendToTransferInstrument
            case "thirdPartyFunding": .thirdPartyFunding
            case "useCard": .useCard
            case "useCardCommercial": .useCardCommercial
            case "useCardConsumer": .useCardConsumer
            case "useCardInRestrictedCountries": .useCardInRestrictedCountries
            case "useCardInRestrictedCountriesCommercial": .useCardInRestrictedCountriesCommercial
            case "useCardInRestrictedCountriesConsumer": .useCardInRestrictedCountriesConsumer
            case "useCardInRestrictedIndustries": .useCardInRestrictedIndustries
            case "useCardInRestrictedIndustriesCommercial": .useCardInRestrictedIndustriesCommercial
            case "useCardInRestrictedIndustriesConsumer": .useCardInRestrictedIndustriesConsumer
            case "useChargeCard": .useChargeCard
            case "useChargeCardCommercial": .useChargeCardCommercial
            case "withdrawFromAtm": .withdrawFromAtm
            case "withdrawFromAtmCommercial": .withdrawFromAtmCommercial
            case "withdrawFromAtmConsumer": .withdrawFromAtmConsumer
            case "withdrawFromAtmInRestrictedCountries": .withdrawFromAtmInRestrictedCountries
            case "withdrawFromAtmInRestrictedCountriesCommercial": .withdrawFromAtmInRestrictedCountriesCommercial
            case "withdrawFromAtmInRestrictedCountriesConsumer": .withdrawFromAtmInRestrictedCountriesConsumer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acceptExternalFunding: "acceptExternalFunding"
        case .acceptPspFunding: "acceptPspFunding"
        case .acceptTransactionInRestrictedCountries: "acceptTransactionInRestrictedCountries"
        case .acceptTransactionInRestrictedCountriesCommercial: "acceptTransactionInRestrictedCountriesCommercial"
        case .acceptTransactionInRestrictedCountriesConsumer: "acceptTransactionInRestrictedCountriesConsumer"
        case .acceptTransactionInRestrictedIndustries: "acceptTransactionInRestrictedIndustries"
        case .acceptTransactionInRestrictedIndustriesCommercial: "acceptTransactionInRestrictedIndustriesCommercial"
        case .acceptTransactionInRestrictedIndustriesConsumer: "acceptTransactionInRestrictedIndustriesConsumer"
        case .acquiring: "acquiring"
        case .atmWithdrawal: "atmWithdrawal"
        case .atmWithdrawalCommercial: "atmWithdrawalCommercial"
        case .atmWithdrawalConsumer: "atmWithdrawalConsumer"
        case .atmWithdrawalInRestrictedCountries: "atmWithdrawalInRestrictedCountries"
        case .atmWithdrawalInRestrictedCountriesCommercial: "atmWithdrawalInRestrictedCountriesCommercial"
        case .atmWithdrawalInRestrictedCountriesConsumer: "atmWithdrawalInRestrictedCountriesConsumer"
        case .authorisedPaymentInstrumentUser: "authorisedPaymentInstrumentUser"
        case .getGrantOffers: "getGrantOffers"
        case .issueBankAccount: "issueBankAccount"
        case .issueCard: "issueCard"
        case .issueCardCommercial: "issueCardCommercial"
        case .issueCardConsumer: "issueCardConsumer"
        case .issueChargeCard: "issueChargeCard"
        case .issueChargeCardCommercial: "issueChargeCardCommercial"
        case .issueCreditLimit: "issueCreditLimit"
        case .localAcceptance: "localAcceptance"
        case .payout: "payout"
        case .payoutToTransferInstrument: "payoutToTransferInstrument"
        case .processing: "processing"
        case .receiveFromBalanceAccount: "receiveFromBalanceAccount"
        case .receiveFromPlatformPayments: "receiveFromPlatformPayments"
        case .receiveFromThirdParty: "receiveFromThirdParty"
        case .receiveFromTransferInstrument: "receiveFromTransferInstrument"
        case .receiveGrants: "receiveGrants"
        case .receivePayments: "receivePayments"
        case .sendToBalanceAccount: "sendToBalanceAccount"
        case .sendToThirdParty: "sendToThirdParty"
        case .sendToTransferInstrument: "sendToTransferInstrument"
        case .thirdPartyFunding: "thirdPartyFunding"
        case .useCard: "useCard"
        case .useCardCommercial: "useCardCommercial"
        case .useCardConsumer: "useCardConsumer"
        case .useCardInRestrictedCountries: "useCardInRestrictedCountries"
        case .useCardInRestrictedCountriesCommercial: "useCardInRestrictedCountriesCommercial"
        case .useCardInRestrictedCountriesConsumer: "useCardInRestrictedCountriesConsumer"
        case .useCardInRestrictedIndustries: "useCardInRestrictedIndustries"
        case .useCardInRestrictedIndustriesCommercial: "useCardInRestrictedIndustriesCommercial"
        case .useCardInRestrictedIndustriesConsumer: "useCardInRestrictedIndustriesConsumer"
        case .useChargeCard: "useChargeCard"
        case .useChargeCardCommercial: "useChargeCardCommercial"
        case .withdrawFromAtm: "withdrawFromAtm"
        case .withdrawFromAtmCommercial: "withdrawFromAtmCommercial"
        case .withdrawFromAtmConsumer: "withdrawFromAtmConsumer"
        case .withdrawFromAtmInRestrictedCountries: "withdrawFromAtmInRestrictedCountries"
        case .withdrawFromAtmInRestrictedCountriesCommercial: "withdrawFromAtmInRestrictedCountriesCommercial"
        case .withdrawFromAtmInRestrictedCountriesConsumer: "withdrawFromAtmInRestrictedCountriesConsumer"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.VerificationError.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dataMissing": .dataMissing
            case "dataReview": .dataReview
            case "invalidInput": .invalidInput
            case "pendingStatus": .pendingStatus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataMissing: "dataMissing"
        case .dataReview: "dataReview"
        case .invalidInput: "invalidInput"
        case .pendingStatus: "pendingStatus"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.VerificationError {
    public enum Capabilities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acceptExternalFunding
        case acceptPspFunding
        case acceptTransactionInRestrictedCountries
        case acceptTransactionInRestrictedCountriesCommercial
        case acceptTransactionInRestrictedCountriesConsumer
        case acceptTransactionInRestrictedIndustries
        case acceptTransactionInRestrictedIndustriesCommercial
        case acceptTransactionInRestrictedIndustriesConsumer
        case acquiring
        case atmWithdrawal
        case atmWithdrawalCommercial
        case atmWithdrawalConsumer
        case atmWithdrawalInRestrictedCountries
        case atmWithdrawalInRestrictedCountriesCommercial
        case atmWithdrawalInRestrictedCountriesConsumer
        case authorisedPaymentInstrumentUser
        case getGrantOffers
        case issueBankAccount
        case issueCard
        case issueCardCommercial
        case issueCardConsumer
        case issueChargeCard
        case issueChargeCardCommercial
        case issueCreditLimit
        case localAcceptance
        case payout
        case payoutToTransferInstrument
        case processing
        case receiveFromBalanceAccount
        case receiveFromPlatformPayments
        case receiveFromThirdParty
        case receiveFromTransferInstrument
        case receiveGrants
        case receivePayments
        case sendToBalanceAccount
        case sendToThirdParty
        case sendToTransferInstrument
        case thirdPartyFunding
        case useCard
        case useCardCommercial
        case useCardConsumer
        case useCardInRestrictedCountries
        case useCardInRestrictedCountriesCommercial
        case useCardInRestrictedCountriesConsumer
        case useCardInRestrictedIndustries
        case useCardInRestrictedIndustriesCommercial
        case useCardInRestrictedIndustriesConsumer
        case useChargeCard
        case useChargeCardCommercial
        case withdrawFromAtm
        case withdrawFromAtmCommercial
        case withdrawFromAtmConsumer
        case withdrawFromAtmInRestrictedCountries
        case withdrawFromAtmInRestrictedCountriesCommercial
        case withdrawFromAtmInRestrictedCountriesConsumer
        case other(String)
    }
}

extension Adyen.Webhooks.Configuration.VerificationError {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataMissing
        case dataReview
        case invalidInput
        case pendingStatus
        case other(String)
    }
}
