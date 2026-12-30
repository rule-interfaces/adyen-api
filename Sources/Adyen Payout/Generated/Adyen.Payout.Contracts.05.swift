public import Adyen_Payout_Types
public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AdyenPayoutContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StoreDetailAndSubmitThirdParty: StoreDetailAndSubmitThirdParty.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty.RequestValues.CallAsFunction
            ) async throws(Adyen.Payout.Failure) -> Adyen.Payout.StoreDetailAndSubmitResponse
        }
    }
}

extension AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty: HTTP.Interface {}

extension AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Payout/v68/storeDetailAndSubmitThirdParty"
        HTTP.Body.json(AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty {
    public enum RequestValues {}
}

extension AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Payout.Amount
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("entityType")
        public var entityType: AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty.RequestValues.CallAsFunction.EntityType
        @Named("merchantAccount")
        public var merchantAccount: String
        public var nationality: String
        public var recurring: Adyen.Payout.Recurring
        public var reference: String
        @Named("shopperEmail")
        public var shopperEmail: String
        @Named("shopperReference")
        public var shopperReference: String
        @Named("additionalData")
        public var additionalData: [String: String]?
        public var bank: Adyen.Payout.BankAccount?
        @Named("billingAddress")
        public var billingAddress: Adyen.Payout.Address?
        public var card: Adyen.Payout.Card?
        @Named("fraudOffset")
        public var fraudOffset: Int32?
        @Named("selectedBrand")
        public var selectedBrand: String?
        @Named("shopperName")
        public var shopperName: Adyen.Payout.Name?
        @Named("shopperStatement")
        public var shopperStatement: String?
        @Named("socialSecurityNumber")
        public var socialSecurityNumber: String?
        @Named("telephoneNumber")
        public var telephoneNumber: String?

        @inline(never)
        public init(
            amount: Adyen.Payout.Amount,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            entityType: AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty.RequestValues.CallAsFunction.EntityType,
            merchantAccount: String,
            nationality: String,
            recurring: Adyen.Payout.Recurring,
            reference: String,
            shopperEmail: String,
            shopperReference: String,
            additionalData: [String: String]? = nil,
            bank: Adyen.Payout.BankAccount? = nil,
            billingAddress: Adyen.Payout.Address? = nil,
            card: Adyen.Payout.Card? = nil,
            fraudOffset: Int32? = nil,
            selectedBrand: String? = nil,
            shopperName: Adyen.Payout.Name? = nil,
            shopperStatement: String? = nil,
            socialSecurityNumber: String? = nil,
            telephoneNumber: String? = nil
        ) {
            self.amount = amount
            self.dateOfBirth = dateOfBirth
            self.entityType = entityType
            self.merchantAccount = merchantAccount
            self.nationality = nationality
            self.recurring = recurring
            self.reference = reference
            self.shopperEmail = shopperEmail
            self.shopperReference = shopperReference
            self.additionalData = additionalData
            self.bank = bank
            self.billingAddress = billingAddress
            self.card = card
            self.fraudOffset = fraudOffset
            self.selectedBrand = selectedBrand
            self.shopperName = shopperName
            self.shopperStatement = shopperStatement
            self.socialSecurityNumber = socialSecurityNumber
            self.telephoneNumber = telephoneNumber
        }
    }
}

extension AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty.RequestValues.CallAsFunction.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NaturalPerson": .naturalPerson
            case "Company": .company
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .naturalPerson: "NaturalPerson"
        case .company: "Company"
        case .other(let value): value
        }
    }
}

extension AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty.RequestValues.CallAsFunction {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case naturalPerson
        case company
        case other(String)
    }
}
