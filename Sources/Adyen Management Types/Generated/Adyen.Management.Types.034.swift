import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Nexo: Hashable, Sendable, JSON.Coded {
        @Named("displayUrls")
        public var displayUrls: Adyen.Management.NotificationUrl?
        public var enabled: Bool?
        @Named("encryptionKey")
        public var encryptionKey: Adyen.Management.Key?
        @Named("eventUrls")
        public var eventUrls: Adyen.Management.EventUrl?
        @Named("nexoEventUrls")
        public var nexoEventUrls: [String]?
        public var notification: Adyen.Management.Notification?

        public init(
            displayUrls: Adyen.Management.NotificationUrl? = nil,
            enabled: Bool? = nil,
            encryptionKey: Adyen.Management.Key? = nil,
            eventUrls: Adyen.Management.EventUrl? = nil,
            nexoEventUrls: [String]? = nil,
            notification: Adyen.Management.Notification? = nil
        ) {
            self.displayUrls = displayUrls
            self.enabled = enabled
            self.encryptionKey = encryptionKey
            self.eventUrls = eventUrls
            self.nexoEventUrls = nexoEventUrls
            self.notification = notification
        }
    }
}
