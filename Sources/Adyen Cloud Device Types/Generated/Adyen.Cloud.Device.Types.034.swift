import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TotalFilter: Hashable, Sendable, JSON.Coded {
        @Named("POIID")
        public var poiid: String?
        @Named("SaleID")
        public var saleId: String?
        @Named("OperatorID")
        public var operatorId: String?
        @Named("ShiftNumber")
        public var shiftNumber: String?
        @Named("TotalsGroupID")
        public var totalsGroupId: String?

        public init(poiid: String? = nil, saleId: String? = nil, operatorId: String? = nil, shiftNumber: String? = nil, totalsGroupId: String? = nil) {
            self.poiid = poiid
            self.saleId = saleId
            self.operatorId = operatorId
            self.shiftNumber = shiftNumber
            self.totalsGroupId = totalsGroupId
        }
    }
}
