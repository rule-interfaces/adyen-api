import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageHeader: Hashable, Sendable, JSON.Coded {
        @Named("MessageClass")
        public var messageClass: Adyen.Cloud.Device.MessageHeader.MessageClass
        @Named("MessageCategory")
        public var messageCategory: Adyen.Cloud.Device.MessageHeader.MessageCategory
        @Named("MessageType")
        public var messageType: Adyen.Cloud.Device.MessageHeader.MessageType
        @Named("SaleID")
        public var saleId: String
        @Named("POIID")
        public var poiid: String
        @Named("ProtocolVersion")
        public var protocolVersion: String?
        @Named("ServiceID")
        public var serviceId: String?
        @Named("DeviceID")
        public var deviceId: String?

        public init(
            messageClass: Adyen.Cloud.Device.MessageHeader.MessageClass,
            messageCategory: Adyen.Cloud.Device.MessageHeader.MessageCategory,
            messageType: Adyen.Cloud.Device.MessageHeader.MessageType,
            saleId: String,
            poiid: String,
            protocolVersion: String? = nil,
            serviceId: String? = nil,
            deviceId: String? = nil
        ) {
            self.messageClass = messageClass
            self.messageCategory = messageCategory
            self.messageType = messageType
            self.saleId = saleId
            self.poiid = poiid
            self.protocolVersion = protocolVersion
            self.serviceId = serviceId
            self.deviceId = deviceId
        }
    }
}

extension Adyen.Cloud.Device.MessageHeader.MessageClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Service": .service
            case "Device": .device
            case "Event": .event
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .service: "Service"
        case .device: "Device"
        case .event: "Event"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.MessageHeader.MessageCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Abort": .abort
            case "Admin": .admin
            case "BalanceInquiry": .balanceInquiry
            case "CardAcquisition": .cardAcquisition
            case "Diagnosis": .diagnosis
            case "Display": .display
            case "EnableService": .enableService
            case "Event": .event
            case "GetTotals": .getTotals
            case "Input": .input
            case "InputUpdate": .inputUpdate
            case "Login": .login
            case "Logout": .logout
            case "Loyalty": .loyalty
            case "Payment": .payment
            case "Print": .print
            case "Reconciliation": .reconciliation
            case "Reversal": .reversal
            case "StoredValue": .storedValue
            case "TransactionStatus": .transactionStatus
            case "None": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abort: "Abort"
        case .admin: "Admin"
        case .balanceInquiry: "BalanceInquiry"
        case .cardAcquisition: "CardAcquisition"
        case .diagnosis: "Diagnosis"
        case .display: "Display"
        case .enableService: "EnableService"
        case .event: "Event"
        case .getTotals: "GetTotals"
        case .input: "Input"
        case .inputUpdate: "InputUpdate"
        case .login: "Login"
        case .logout: "Logout"
        case .loyalty: "Loyalty"
        case .payment: "Payment"
        case .print: "Print"
        case .reconciliation: "Reconciliation"
        case .reversal: "Reversal"
        case .storedValue: "StoredValue"
        case .transactionStatus: "TransactionStatus"
        case .none: "None"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.MessageHeader.MessageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Request": .request
            case "Response": .response
            case "Notification": .notification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .request: "Request"
        case .response: "Response"
        case .notification: "Notification"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.MessageHeader {
    public enum MessageClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case service
        case device
        case event
        case other(String)
    }
}

extension Adyen.Cloud.Device.MessageHeader {
    public enum MessageCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abort
        case admin
        case balanceInquiry
        case cardAcquisition
        case diagnosis
        case display
        case enableService
        case event
        case getTotals
        case input
        case inputUpdate
        case login
        case logout
        case loyalty
        case payment
        case print
        case reconciliation
        case reversal
        case storedValue
        case transactionStatus
        case none
        case other(String)
    }
}

extension Adyen.Cloud.Device.MessageHeader {
    public enum MessageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case request
        case response
        case notification
        case other(String)
    }
}
