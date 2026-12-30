import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentAcquirerData: Hashable, Sendable, JSON.Coded {
        @Named("MerchantID")
        public var merchantId: String
        @Named("AcquirerPOIID")
        public var acquirerPoiid: String
        @Named("AcquirerID")
        public var acquirerId: String?
        @Named("AcquirerTransactionID")
        public var acquirerTransactionId: Adyen.Cloud.Device.TransactionIDType?
        @Named("ApprovalCode")
        public var approvalCode: String?
        @Named("HostReconciliationID")
        public var hostReconciliationId: String?

        public init(
            merchantId: String,
            acquirerPoiid: String,
            acquirerId: String? = nil,
            acquirerTransactionId: Adyen.Cloud.Device.TransactionIDType? = nil,
            approvalCode: String? = nil,
            hostReconciliationId: String? = nil
        ) {
            self.merchantId = merchantId
            self.acquirerPoiid = acquirerPoiid
            self.acquirerId = acquirerId
            self.acquirerTransactionId = acquirerTransactionId
            self.approvalCode = approvalCode
            self.hostReconciliationId = hostReconciliationId
        }
    }
}
