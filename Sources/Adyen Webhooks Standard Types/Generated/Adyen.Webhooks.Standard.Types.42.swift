import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Standard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AchNotificationOfChangeNotificationRequestData: Hashable, Sendable, JSON.Coded {
        @Named("notificationOfChange")
        public var notificationOfChange: Adyen.Webhooks.Standard.AchNotificationOfChangeNotificationRequestDataNoc
        @Named("pspReference")
        public var pspReference: String
        @Named("shopperReference")
        public var shopperReference: String

        public init(notificationOfChange: Adyen.Webhooks.Standard.AchNotificationOfChangeNotificationRequestDataNoc, pspReference: String, shopperReference: String) {
            self.notificationOfChange = notificationOfChange
            self.pspReference = pspReference
            self.shopperReference = shopperReference
        }
    }
}
