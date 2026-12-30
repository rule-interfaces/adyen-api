public import Adyen_Payout_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPayoutContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payout: Payout.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenPayoutContracts.API.Payout.RequestValues.CallAsFunction) async throws(Adyen.Payout.Failure) -> Adyen.Payout.PayoutResponse
        }
    }
}

extension AdyenPayoutContracts.API.Payout: HTTP.Interface {}

extension AdyenPayoutContracts.API.Payout.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Payout/v68/payout"
        HTTP.Body.json(AdyenPayoutContracts.API.Payout.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPayoutContracts.API.Payout {
    public enum RequestValues {}
}

extension AdyenPayoutContracts.API.Payout.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Payout.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        public var reference: String
        @Named("billingAddress")
        public var billingAddress: Adyen.Payout.Address?
        public var card: Adyen.Payout.Card?
        @Named("fraudOffset")
        public var fraudOffset: Int32?
        @Named("fundSource")
        public var fundSource: Adyen.Payout.FundSource?
        public var recurring: Adyen.Payout.Recurring?
        @Named("selectedRecurringDetailReference")
        public var selectedRecurringDetailReference: String?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperInteraction")
        public var shopperInteraction: AdyenPayoutContracts.API.Payout.RequestValues.CallAsFunction.ShopperInteraction?
        @Named("shopperName")
        public var shopperName: Adyen.Payout.Name?
        @Named("shopperReference")
        public var shopperReference: String?
        @Named("telephoneNumber")
        public var telephoneNumber: String?

        @inline(never)
        public init(
            amount: Adyen.Payout.Amount,
            merchantAccount: String,
            reference: String,
            billingAddress: Adyen.Payout.Address? = nil,
            card: Adyen.Payout.Card? = nil,
            fraudOffset: Int32? = nil,
            fundSource: Adyen.Payout.FundSource? = nil,
            recurring: Adyen.Payout.Recurring? = nil,
            selectedRecurringDetailReference: String? = nil,
            shopperEmail: String? = nil,
            shopperInteraction: AdyenPayoutContracts.API.Payout.RequestValues.CallAsFunction.ShopperInteraction? = nil,
            shopperName: Adyen.Payout.Name? = nil,
            shopperReference: String? = nil,
            telephoneNumber: String? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.reference = reference
            self.billingAddress = billingAddress
            self.card = card
            self.fraudOffset = fraudOffset
            self.fundSource = fundSource
            self.recurring = recurring
            self.selectedRecurringDetailReference = selectedRecurringDetailReference
            self.shopperEmail = shopperEmail
            self.shopperInteraction = shopperInteraction
            self.shopperName = shopperName
            self.shopperReference = shopperReference
            self.telephoneNumber = telephoneNumber
        }
    }
}

extension AdyenPayoutContracts.API.Payout.RequestValues.CallAsFunction.ShopperInteraction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Ecommerce": .ecommerce
            case "ContAuth": .contAuth
            case "Moto": .moto
            case "POS": .pos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ecommerce: "Ecommerce"
        case .contAuth: "ContAuth"
        case .moto: "Moto"
        case .pos: "POS"
        case .other(let value): value
        }
    }
}

extension AdyenPayoutContracts.API.Payout.RequestValues.CallAsFunction {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case contAuth
        case moto
        case pos
        case other(String)
    }
}
