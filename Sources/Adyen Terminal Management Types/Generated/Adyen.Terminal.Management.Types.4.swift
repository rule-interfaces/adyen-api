public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Terminal.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTerminalDetailsResponse: Hashable, Sendable, JSON.Coded {
        @Named("companyAccount")
        public var companyAccount: String
        public var terminal: String
        @Named("bluetoothIp")
        public var bluetoothIp: String?
        @Named("bluetoothMac")
        public var bluetoothMac: String?
        public var country: String?
        @Named("deviceModel")
        public var deviceModel: String?
        @Named("dhcpEnabled")
        public var dhcpEnabled: Bool?
        @Named("displayLabel")
        public var displayLabel: String?
        @Named("ethernetIp")
        public var ethernetIp: String?
        @Named("ethernetMac")
        public var ethernetMac: String?
        @Named("firmwareVersion")
        public var firmwareVersion: String?
        public var iccid: String?
        @Named("lastActivityDateTime")
        public var lastActivityDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastTransactionDateTime")
        public var lastTransactionDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("linkNegotiation")
        public var linkNegotiation: String?
        @Named("merchantAccount")
        public var merchantAccount: String?
        @Named("merchantInventory")
        public var merchantInventory: Bool?
        @Named("permanentTerminalId")
        public var permanentTerminalId: String?
        @Named("serialNumber")
        public var serialNumber: String?
        @Named("simStatus")
        public var simStatus: String?
        public var store: String?
        @Named("storeDetails")
        public var storeDetails: Adyen.Terminal.Management.Store?
        @Named("terminalStatus")
        public var terminalStatus: Adyen.Terminal.Management.GetTerminalDetailsResponse.TerminalStatus?
        @Named("wifiIp")
        public var wifiIp: String?
        @Named("wifiMac")
        public var wifiMac: String?

        @inline(never)
        public init(
            companyAccount: String,
            terminal: String,
            bluetoothIp: String? = nil,
            bluetoothMac: String? = nil,
            country: String? = nil,
            deviceModel: String? = nil,
            dhcpEnabled: Bool? = nil,
            displayLabel: String? = nil,
            ethernetIp: String? = nil,
            ethernetMac: String? = nil,
            firmwareVersion: String? = nil,
            iccid: String? = nil,
            lastActivityDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastTransactionDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            linkNegotiation: String? = nil,
            merchantAccount: String? = nil,
            merchantInventory: Bool? = nil,
            permanentTerminalId: String? = nil,
            serialNumber: String? = nil,
            simStatus: String? = nil,
            store: String? = nil,
            storeDetails: Adyen.Terminal.Management.Store? = nil,
            terminalStatus: Adyen.Terminal.Management.GetTerminalDetailsResponse.TerminalStatus? = nil,
            wifiIp: String? = nil,
            wifiMac: String? = nil
        ) {
            self.companyAccount = companyAccount
            self.terminal = terminal
            self.bluetoothIp = bluetoothIp
            self.bluetoothMac = bluetoothMac
            self.country = country
            self.deviceModel = deviceModel
            self.dhcpEnabled = dhcpEnabled
            self.displayLabel = displayLabel
            self.ethernetIp = ethernetIp
            self.ethernetMac = ethernetMac
            self.firmwareVersion = firmwareVersion
            self.iccid = iccid
            self.lastActivityDateTime = lastActivityDateTime
            self.lastTransactionDateTime = lastTransactionDateTime
            self.linkNegotiation = linkNegotiation
            self.merchantAccount = merchantAccount
            self.merchantInventory = merchantInventory
            self.permanentTerminalId = permanentTerminalId
            self.serialNumber = serialNumber
            self.simStatus = simStatus
            self.store = store
            self.storeDetails = storeDetails
            self.terminalStatus = terminalStatus
            self.wifiIp = wifiIp
            self.wifiMac = wifiMac
        }
    }
}

extension Adyen.Terminal.Management.GetTerminalDetailsResponse.TerminalStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OnlineLast1Day": .onlineLast1Day
            case "OnlineLast2Days": .onlineLast2Days
            case "OnlineLast3Days": .onlineLast3Days
            case "OnlineLast4Days": .onlineLast4Days
            case "OnlineLast5Days": .onlineLast5Days
            case "OnlineLast6Days": .onlineLast6Days
            case "OnlineLast7Days": .onlineLast7Days
            case "OnlineToday": .onlineToday
            case "ReAssignToInventoryPending": .reAssignToInventoryPending
            case "ReAssignToMerchantInventoryPending": .reAssignToMerchantInventoryPending
            case "ReAssignToStorePending": .reAssignToStorePending
            case "SwitchedOff": .switchedOff
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onlineLast1Day: "OnlineLast1Day"
        case .onlineLast2Days: "OnlineLast2Days"
        case .onlineLast3Days: "OnlineLast3Days"
        case .onlineLast4Days: "OnlineLast4Days"
        case .onlineLast5Days: "OnlineLast5Days"
        case .onlineLast6Days: "OnlineLast6Days"
        case .onlineLast7Days: "OnlineLast7Days"
        case .onlineToday: "OnlineToday"
        case .reAssignToInventoryPending: "ReAssignToInventoryPending"
        case .reAssignToMerchantInventoryPending: "ReAssignToMerchantInventoryPending"
        case .reAssignToStorePending: "ReAssignToStorePending"
        case .switchedOff: "SwitchedOff"
        case .other(let value): value
        }
    }
}

extension Adyen.Terminal.Management.GetTerminalDetailsResponse {
    public enum TerminalStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onlineLast1Day
        case onlineLast2Days
        case onlineLast3Days
        case onlineLast4Days
        case onlineLast5Days
        case onlineLast6Days
        case onlineLast7Days
        case onlineToday
        case reAssignToInventoryPending
        case reAssignToMerchantInventoryPending
        case reAssignToStorePending
        case switchedOff
        case other(String)
    }
}
