import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyAcquirerData: Hashable, Sendable, JSON.Coded {
        @Named("LoyaltyAcquirerID")
        public var loyaltyAcquirerId: String?
        @Named("ApprovalCode")
        public var approvalCode: String?
        @Named("LoyaltyTransactionID")
        public var loyaltyTransactionId: Adyen.Cloud.Device.TransactionIDType?
        @Named("HostReconciliationID")
        public var hostReconciliationId: String?

        public init(loyaltyAcquirerId: String? = nil, approvalCode: String? = nil, loyaltyTransactionId: Adyen.Cloud.Device.TransactionIDType? = nil, hostReconciliationId: String? = nil) {
            self.loyaltyAcquirerId = loyaltyAcquirerId
            self.approvalCode = approvalCode
            self.loyaltyTransactionId = loyaltyTransactionId
            self.hostReconciliationId = hostReconciliationId
        }
    }
}
