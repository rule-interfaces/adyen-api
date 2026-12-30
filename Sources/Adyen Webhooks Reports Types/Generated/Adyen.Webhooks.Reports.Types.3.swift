public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Reports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportNotificationData: Hashable, Sendable, JSON.Coded {
        @Named("downloadUrl")
        public var downloadUrl: String
        @Named("fileName")
        public var fileName: String
        @Named("reportType")
        public var reportType: String
        @Named("accountHolder")
        public var accountHolder: Adyen.Webhooks.Reports.ResourceReference?
        @Named("balanceAccount")
        public var balanceAccount: Adyen.Webhooks.Reports.ResourceReference?
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?

        public init(
            downloadUrl: String,
            fileName: String,
            reportType: String,
            accountHolder: Adyen.Webhooks.Reports.ResourceReference? = nil,
            balanceAccount: Adyen.Webhooks.Reports.ResourceReference? = nil,
            balancePlatform: String? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil
        ) {
            self.downloadUrl = downloadUrl
            self.fileName = fileName
            self.reportType = reportType
            self.accountHolder = accountHolder
            self.balanceAccount = balanceAccount
            self.balancePlatform = balancePlatform
            self.creationDate = creationDate
            self.id = id
        }
    }
}
