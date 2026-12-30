import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Notification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationConfigurationDetails: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        @Named("apiVersion")
        public var apiVersion: Int32?
        public var description: String?
        @Named("eventConfigs")
        public var eventConfigs: [Adyen.Platforms.Notification.NotificationEventConfiguration]?
        @Named("hmacSignatureKey")
        public var hmacSignatureKey: String?
        @Named("notificationId")
        public var notificationId: Int64?
        @Named("notifyPassword")
        public var notifyPassword: String?
        @Named("notifyURL")
        public var notifyUrl: String?
        @Named("notifyUsername")
        public var notifyUsername: String?
        @Named("sslProtocol")
        public var sslProtocol: Adyen.Platforms.Notification.NotificationConfigurationDetails.SslProtocol?

        public init(
            active: Bool? = nil,
            apiVersion: Int32? = nil,
            description: String? = nil,
            eventConfigs: [Adyen.Platforms.Notification.NotificationEventConfiguration]? = nil,
            hmacSignatureKey: String? = nil,
            notificationId: Int64? = nil,
            notifyPassword: String? = nil,
            notifyUrl: String? = nil,
            notifyUsername: String? = nil,
            sslProtocol: Adyen.Platforms.Notification.NotificationConfigurationDetails.SslProtocol? = nil
        ) {
            self.active = active
            self.apiVersion = apiVersion
            self.description = description
            self.eventConfigs = eventConfigs
            self.hmacSignatureKey = hmacSignatureKey
            self.notificationId = notificationId
            self.notifyPassword = notifyPassword
            self.notifyUrl = notifyUrl
            self.notifyUsername = notifyUsername
            self.sslProtocol = sslProtocol
        }
    }
}

extension Adyen.Platforms.Notification.NotificationConfigurationDetails.SslProtocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TLSv12": .tlsv12
            case "TLSv13": .tlsv13
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tlsv12: "TLSv12"
        case .tlsv13: "TLSv13"
        case .other(let value): value
        }
    }
}

extension Adyen.Platforms.Notification.NotificationConfigurationDetails {
    public enum SslProtocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tlsv12
        case tlsv13
        case other(String)
    }
}

extension Adyen.Platforms.Notification.NotificationConfigurationDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "active": active as Any,
                "apiVersion": apiVersion as Any,
                "description": description as Any,
                "eventConfigs": eventConfigs as Any,
                "hmacSignatureKey": hmacSignatureKey.map { _ in "hidden" } as Any,
                "notificationId": notificationId as Any,
                "notifyPassword": notifyPassword.map { _ in "hidden" } as Any,
                "notifyUrl": notifyUrl as Any,
                "notifyUsername": notifyUsername as Any,
                "sslProtocol": sslProtocol as Any,
            ],
            displayStyle: .struct
        )
    }
}
