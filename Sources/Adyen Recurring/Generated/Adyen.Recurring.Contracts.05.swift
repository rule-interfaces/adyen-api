public import Adyen_Recurring_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenRecurringContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotifyShopper: NotifyShopper.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenRecurringContracts.API.NotifyShopper.RequestValues.CallAsFunction) async throws(Adyen.Recurring.Failure) -> Adyen.Recurring.NotifyShopperResult
        }
    }
}

extension AdyenRecurringContracts.API.NotifyShopper: HTTP.Interface {}

extension AdyenRecurringContracts.API.NotifyShopper.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Recurring/v68/notifyShopper"
        HTTP.Body.json(AdyenRecurringContracts.API.NotifyShopper.RequestValues.CallAsFunction.self)
    }
}

extension AdyenRecurringContracts.API.NotifyShopper {
    public enum RequestValues {}
}

extension AdyenRecurringContracts.API.NotifyShopper.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Recurring.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        public var reference: String
        @Named("shopperReference")
        public var shopperReference: String
        @Named("billingDate")
        public var billingDate: String?
        @Named("billingSequenceNumber")
        public var billingSequenceNumber: String?
        @Named("displayedReference")
        public var displayedReference: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(
            amount: Adyen.Recurring.Amount,
            merchantAccount: String,
            reference: String,
            shopperReference: String,
            billingDate: String? = nil,
            billingSequenceNumber: String? = nil,
            displayedReference: String? = nil,
            recurringDetailReference: String? = nil,
            storedPaymentMethodId: String? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.reference = reference
            self.shopperReference = shopperReference
            self.billingDate = billingDate
            self.billingSequenceNumber = billingSequenceNumber
            self.displayedReference = displayedReference
            self.recurringDetailReference = recurringDetailReference
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}
