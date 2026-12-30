import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageReference: Hashable, Sendable, JSON.Coded {
        @Named("MessageCategory")
        public var messageCategory: Adyen.Cloud.Device.MessageReference.MessageCategory?
        @Named("ServiceID")
        public var serviceId: String?
        @Named("DeviceID")
        public var deviceId: String?
        @Named("SaleID")
        public var saleId: String?
        @Named("POIID")
        public var poiid: String?

        public init(messageCategory: Adyen.Cloud.Device.MessageReference.MessageCategory? = nil, serviceId: String? = nil, deviceId: String? = nil, saleId: String? = nil, poiid: String? = nil) {
            self.messageCategory = messageCategory
            self.serviceId = serviceId
            self.deviceId = deviceId
            self.saleId = saleId
            self.poiid = poiid
        }
    }
}

extension Adyen.Cloud.Device.MessageReference.MessageCategory {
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

extension Adyen.Cloud.Device.MessageReference {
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
