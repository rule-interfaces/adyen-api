import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OriginalPOITransaction: Hashable, Sendable, JSON.Coded {
        @Named("SaleID")
        public var saleId: String?
        @Named("POIID")
        public var poiid: String?
        @Named("POITransactionID")
        public var poiTransactionId: Adyen.Cloud.Device.TransactionIDType?
        @Named("ReuseCardDataFlag")
        public var reuseCardDataFlag: Bool?
        @Named("ApprovalCode")
        public var approvalCode: String?
        @Named("AcquirerID")
        public var acquirerId: String?
        @Named("AmountValue")
        public var amountValue: JSON.Decimal?
        @Named("HostTransactionID")
        public var hostTransactionId: Adyen.Cloud.Device.TransactionIDType?

        public init(
            saleId: String? = nil,
            poiid: String? = nil,
            poiTransactionId: Adyen.Cloud.Device.TransactionIDType? = nil,
            reuseCardDataFlag: Bool? = nil,
            approvalCode: String? = nil,
            acquirerId: String? = nil,
            amountValue: JSON.Decimal? = nil,
            hostTransactionId: Adyen.Cloud.Device.TransactionIDType? = nil
        ) {
            self.saleId = saleId
            self.poiid = poiid
            self.poiTransactionId = poiTransactionId
            self.reuseCardDataFlag = reuseCardDataFlag
            self.approvalCode = approvalCode
            self.acquirerId = acquirerId
            self.amountValue = amountValue
            self.hostTransactionId = hostTransactionId
        }
    }
}
