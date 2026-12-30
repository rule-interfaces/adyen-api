public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Reports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Reports.ReportNotificationData
        public var environment: String
        public let type: Adyen.Webhooks.Reports.ReportNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(data: Adyen.Webhooks.Reports.ReportNotificationData, environment: String, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.data = data
            self.environment = environment
            self.timestamp = timestamp
            self.type = .balancePlatformReportCreated
        }

        private init(
            data: Adyen.Webhooks.Reports.ReportNotificationData,
            environment: String,
            type: Adyen.Webhooks.Reports.ReportNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Reports.ReportNotificationRequest.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Reports.ReportNotificationRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case balancePlatformReportCreated = "balancePlatform.report.created"
    }
}
