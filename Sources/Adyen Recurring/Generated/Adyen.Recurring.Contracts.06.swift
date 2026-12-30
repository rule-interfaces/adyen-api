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
    public struct ScheduleAccountUpdater: ScheduleAccountUpdater.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenRecurringContracts.API.ScheduleAccountUpdater.RequestValues.CallAsFunction
            ) async throws(Adyen.Recurring.Failure) -> Adyen.Recurring.ScheduleAccountUpdaterResult
        }
    }
}

extension AdyenRecurringContracts.API.ScheduleAccountUpdater: HTTP.Interface {}

extension AdyenRecurringContracts.API.ScheduleAccountUpdater.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Recurring/v68/scheduleAccountUpdater"
        HTTP.Body.json(AdyenRecurringContracts.API.ScheduleAccountUpdater.RequestValues.CallAsFunction.self)
    }
}

extension AdyenRecurringContracts.API.ScheduleAccountUpdater {
    public enum RequestValues {}
}

extension AdyenRecurringContracts.API.ScheduleAccountUpdater.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        public var reference: String
        @Named("additionalData")
        public var additionalData: [String: String]?
        public var card: Adyen.Recurring.Card?
        @Named("selectedRecurringDetailReference")
        public var selectedRecurringDetailReference: String?
        @Named("shopperReference")
        public var shopperReference: String?

        public init(
            merchantAccount: String,
            reference: String,
            additionalData: [String: String]? = nil,
            card: Adyen.Recurring.Card? = nil,
            selectedRecurringDetailReference: String? = nil,
            shopperReference: String? = nil
        ) {
            self.merchantAccount = merchantAccount
            self.reference = reference
            self.additionalData = additionalData
            self.card = card
            self.selectedRecurringDetailReference = selectedRecurringDetailReference
            self.shopperReference = shopperReference
        }
    }
}
