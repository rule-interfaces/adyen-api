import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SaleData: Hashable, Sendable, JSON.Coded {
        @Named("SaleTransactionID")
        public var saleTransactionId: Adyen.Cloud.Device.TransactionIDType
        @Named("OperatorID")
        public var operatorId: String?
        @Named("OperatorLanguage")
        public var operatorLanguage: String?
        @Named("ShiftNumber")
        public var shiftNumber: String?
        @Named("SaleReferenceID")
        public var saleReferenceId: String?
        @Named("SaleTerminalData")
        public var saleTerminalData: Adyen.Cloud.Device.SaleTerminalData?
        @Named("TokenRequestedType")
        public var tokenRequestedType: Adyen.Cloud.Device.SaleData.TokenRequestedType?
        @Named("CustomerOrderID")
        public var customerOrderId: String?
        @Named("CustomerOrderReq")
        public var customerOrderReq: [Adyen.Cloud.Device.SaleData.CustomerOrderReq]?
        @Named("SaleToPOIData")
        public var saleToPoiData: String?
        @Named("SaleToAcquirerData")
        public var saleToAcquirerData: String?
        @Named("SaleToIssuerData")
        public var saleToIssuerData: Adyen.Cloud.Device.SaleToIssuerData?

        public init(
            saleTransactionId: Adyen.Cloud.Device.TransactionIDType,
            operatorId: String? = nil,
            operatorLanguage: String? = nil,
            shiftNumber: String? = nil,
            saleReferenceId: String? = nil,
            saleTerminalData: Adyen.Cloud.Device.SaleTerminalData? = nil,
            tokenRequestedType: Adyen.Cloud.Device.SaleData.TokenRequestedType? = nil,
            customerOrderId: String? = nil,
            customerOrderReq: [Adyen.Cloud.Device.SaleData.CustomerOrderReq]? = nil,
            saleToPoiData: String? = nil,
            saleToAcquirerData: String? = nil,
            saleToIssuerData: Adyen.Cloud.Device.SaleToIssuerData? = nil
        ) {
            self.saleTransactionId = saleTransactionId
            self.operatorId = operatorId
            self.operatorLanguage = operatorLanguage
            self.shiftNumber = shiftNumber
            self.saleReferenceId = saleReferenceId
            self.saleTerminalData = saleTerminalData
            self.tokenRequestedType = tokenRequestedType
            self.customerOrderId = customerOrderId
            self.customerOrderReq = customerOrderReq
            self.saleToPoiData = saleToPoiData
            self.saleToAcquirerData = saleToAcquirerData
            self.saleToIssuerData = saleToIssuerData
        }
    }
}

extension Adyen.Cloud.Device.SaleData.TokenRequestedType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Transaction": .transaction
            case "Customer": .customer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .transaction: "Transaction"
        case .customer: "Customer"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.SaleData.CustomerOrderReq {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Open": .open
            case "Closed": .closed
            case "Both": .both
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "Open"
        case .closed: "Closed"
        case .both: "Both"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.SaleData {
    public enum TokenRequestedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transaction
        case customer
        case other(String)
    }
}

extension Adyen.Cloud.Device.SaleData {
    public enum CustomerOrderReq: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case both
        case other(String)
    }
}
