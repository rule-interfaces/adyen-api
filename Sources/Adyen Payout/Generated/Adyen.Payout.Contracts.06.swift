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
    public struct SubmitThirdParty: SubmitThirdParty.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenPayoutContracts.API.SubmitThirdParty.RequestValues.CallAsFunction) async throws(Adyen.Payout.Failure) -> Adyen.Payout.SubmitResponse
        }
    }
}

extension AdyenPayoutContracts.API.SubmitThirdParty: HTTP.Interface {}

extension AdyenPayoutContracts.API.SubmitThirdParty.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Payout/v68/submitThirdParty"
        HTTP.Body.json(AdyenPayoutContracts.API.SubmitThirdParty.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPayoutContracts.API.SubmitThirdParty {
    public enum RequestValues {}
}

extension AdyenPayoutContracts.API.SubmitThirdParty.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Payout.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        public var recurring: Adyen.Payout.Recurring
        public var reference: String
        @Named("selectedRecurringDetailReference")
        public var selectedRecurringDetailReference: String
        @Named("shopperEmail")
        public var shopperEmail: String
        @Named("shopperReference")
        public var shopperReference: String
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("entityType")
        public var entityType: AdyenPayoutContracts.API.SubmitThirdParty.RequestValues.CallAsFunction.EntityType?
        @Named("fraudOffset")
        public var fraudOffset: Int32?
        public var nationality: String?
        @Named("shopperName")
        public var shopperName: Adyen.Payout.Name?
        @Named("shopperStatement")
        public var shopperStatement: String?
        @Named("socialSecurityNumber")
        public var socialSecurityNumber: String?

        public init(
            amount: Adyen.Payout.Amount,
            merchantAccount: String,
            recurring: Adyen.Payout.Recurring,
            reference: String,
            selectedRecurringDetailReference: String,
            shopperEmail: String,
            shopperReference: String,
            additionalData: [String: String]? = nil,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            entityType: AdyenPayoutContracts.API.SubmitThirdParty.RequestValues.CallAsFunction.EntityType? = nil,
            fraudOffset: Int32? = nil,
            nationality: String? = nil,
            shopperName: Adyen.Payout.Name? = nil,
            shopperStatement: String? = nil,
            socialSecurityNumber: String? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.recurring = recurring
            self.reference = reference
            self.selectedRecurringDetailReference = selectedRecurringDetailReference
            self.shopperEmail = shopperEmail
            self.shopperReference = shopperReference
            self.additionalData = additionalData
            self.dateOfBirth = dateOfBirth
            self.entityType = entityType
            self.fraudOffset = fraudOffset
            self.nationality = nationality
            self.shopperName = shopperName
            self.shopperStatement = shopperStatement
            self.socialSecurityNumber = socialSecurityNumber
        }
    }
}

extension AdyenPayoutContracts.API.SubmitThirdParty.RequestValues.CallAsFunction.EntityType {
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

extension AdyenPayoutContracts.API.SubmitThirdParty.RequestValues.CallAsFunction {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case naturalPerson
        case company
        case other(String)
    }
}
