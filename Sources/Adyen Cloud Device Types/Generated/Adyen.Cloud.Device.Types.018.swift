public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginRequest: Hashable, Sendable, JSON.Coded {
        @Named("DateTime")
        public var dateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("SaleSoftware")
        public var saleSoftware: Adyen.Cloud.Device.SaleSoftware
        @Named("OperatorLanguage")
        public var operatorLanguage: String
        @Named("SaleTerminalData")
        public var saleTerminalData: Adyen.Cloud.Device.SaleTerminalData?
        @Named("TrainingModeFlag")
        public var trainingModeFlag: Bool?
        @Named("OperatorID")
        public var operatorId: String?
        @Named("ShiftNumber")
        public var shiftNumber: String?
        @Named("TokenRequestedType")
        public var tokenRequestedType: Adyen.Cloud.Device.LoginRequest.TokenRequestedType?
        @Named("CustomerOrderReq")
        public var customerOrderReq: [Adyen.Cloud.Device.LoginRequest.CustomerOrderReq]?
        @Named("POISerialNumber")
        public var poiSerialNumber: String?

        public init(
            dateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            saleSoftware: Adyen.Cloud.Device.SaleSoftware,
            operatorLanguage: String,
            saleTerminalData: Adyen.Cloud.Device.SaleTerminalData? = nil,
            trainingModeFlag: Bool? = nil,
            operatorId: String? = nil,
            shiftNumber: String? = nil,
            tokenRequestedType: Adyen.Cloud.Device.LoginRequest.TokenRequestedType? = nil,
            customerOrderReq: [Adyen.Cloud.Device.LoginRequest.CustomerOrderReq]? = nil,
            poiSerialNumber: String? = nil
        ) {
            self.dateTime = dateTime
            self.saleSoftware = saleSoftware
            self.operatorLanguage = operatorLanguage
            self.saleTerminalData = saleTerminalData
            self.trainingModeFlag = trainingModeFlag
            self.operatorId = operatorId
            self.shiftNumber = shiftNumber
            self.tokenRequestedType = tokenRequestedType
            self.customerOrderReq = customerOrderReq
            self.poiSerialNumber = poiSerialNumber
        }
    }
}

extension Adyen.Cloud.Device.LoginRequest.TokenRequestedType {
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

extension Adyen.Cloud.Device.LoginRequest.CustomerOrderReq {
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

extension Adyen.Cloud.Device.LoginRequest {
    public enum TokenRequestedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transaction
        case customer
        case other(String)
    }
}

extension Adyen.Cloud.Device.LoginRequest {
    public enum CustomerOrderReq: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case both
        case other(String)
    }
}
