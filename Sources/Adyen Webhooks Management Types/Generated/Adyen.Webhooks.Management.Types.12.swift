public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalSettingsNotificationRequest: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var data: Adyen.Webhooks.Management.TerminalSettingsData
        public var environment: String
        public let type: Adyen.Webhooks.Management.TerminalSettingsNotificationRequest.TypeValue

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, data: Adyen.Webhooks.Management.TerminalSettingsData, environment: String) {
            self.createdAt = createdAt
            self.data = data
            self.environment = environment
            self.type = .terminalSettingsModified
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            data: Adyen.Webhooks.Management.TerminalSettingsData,
            environment: String,
            type: Adyen.Webhooks.Management.TerminalSettingsNotificationRequest.TypeValue
        ) {
            self.createdAt = createdAt
            self.data = data
            self.environment = environment
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Management.TerminalSettingsNotificationRequest.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Management.TerminalSettingsNotificationRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terminalSettingsModified = "terminalSettings.modified"
    }
}
