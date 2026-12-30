import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Standard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectDebitNotificationOfChangeNotificationRequestData: Hashable, Sendable, JSON.Coded {
        @Named("notificationOfChange")
        public var notificationOfChange: Adyen.Webhooks.Standard.DirectDebitNoticeOfChangeNotificationRequestDataNoc
        @Named("pspReference")
        public var pspReference: String
        @Named("shopperReference")
        public var shopperReference: String

        public init(notificationOfChange: Adyen.Webhooks.Standard.DirectDebitNoticeOfChangeNotificationRequestDataNoc, pspReference: String, shopperReference: String) {
            self.notificationOfChange = notificationOfChange
            self.pspReference = pspReference
            self.shopperReference = shopperReference
        }
    }
}
