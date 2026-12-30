import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTotalsRequest: Hashable, Sendable, JSON.Coded {
        @Named("TotalDetails")
        public var totalDetails: [Adyen.Cloud.Device.GetTotalsRequest.TotalDetails]?
        @Named("TotalFilter")
        public var totalFilter: Adyen.Cloud.Device.TotalFilter?

        public init(totalDetails: [Adyen.Cloud.Device.GetTotalsRequest.TotalDetails]? = nil, totalFilter: Adyen.Cloud.Device.TotalFilter? = nil) {
            self.totalDetails = totalDetails
            self.totalFilter = totalFilter
        }
    }
}

extension Adyen.Cloud.Device.GetTotalsRequest.TotalDetails {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POIID": .poiid
            case "SaleID": .saleId
            case "OperatorID": .operatorId
            case "ShiftNumber": .shiftNumber
            case "TotalsGroupID": .totalsGroupId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .poiid: "POIID"
        case .saleId: "SaleID"
        case .operatorId: "OperatorID"
        case .shiftNumber: "ShiftNumber"
        case .totalsGroupId: "TotalsGroupID"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.GetTotalsRequest {
    public enum TotalDetails: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case poiid
        case saleId
        case operatorId
        case shiftNumber
        case totalsGroupId
        case other(String)
    }
}
