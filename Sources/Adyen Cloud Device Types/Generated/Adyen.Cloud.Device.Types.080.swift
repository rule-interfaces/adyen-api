import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct POIStatus: Hashable, Sendable, JSON.Coded {
        @Named("GlobalStatus")
        public var globalStatus: Adyen.Cloud.Device.POIStatus.GlobalStatus
        @Named("SecurityOKFlag")
        public var securityOkFlag: Bool?
        @Named("PEDOKFlag")
        public var pedokFlag: Bool?
        @Named("CardReaderOKFlag")
        public var cardReaderOkFlag: Bool?
        @Named("PrinterStatus")
        public var printerStatus: Adyen.Cloud.Device.POIStatus.PrinterStatus?
        @Named("CommunicationOKFlag")
        public var communicationOkFlag: Bool?
        @Named("FraudPreventionFlag")
        public var fraudPreventionFlag: Bool?

        public init(
            globalStatus: Adyen.Cloud.Device.POIStatus.GlobalStatus,
            securityOkFlag: Bool? = nil,
            pedokFlag: Bool? = nil,
            cardReaderOkFlag: Bool? = nil,
            printerStatus: Adyen.Cloud.Device.POIStatus.PrinterStatus? = nil,
            communicationOkFlag: Bool? = nil,
            fraudPreventionFlag: Bool? = nil
        ) {
            self.globalStatus = globalStatus
            self.securityOkFlag = securityOkFlag
            self.pedokFlag = pedokFlag
            self.cardReaderOkFlag = cardReaderOkFlag
            self.printerStatus = printerStatus
            self.communicationOkFlag = communicationOkFlag
            self.fraudPreventionFlag = fraudPreventionFlag
        }
    }
}

extension Adyen.Cloud.Device.POIStatus.GlobalStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OK": .ok
            case "Busy": .busy
            case "Maintenance": .maintenance
            case "Unreachable": .unreachable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "OK"
        case .busy: "Busy"
        case .maintenance: "Maintenance"
        case .unreachable: "Unreachable"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.POIStatus.PrinterStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OK": .ok
            case "PaperLow": .paperLow
            case "NoPaper": .noPaper
            case "PaperJam": .paperJam
            case "OutOfOrder": .outOfOrder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "OK"
        case .paperLow: "PaperLow"
        case .noPaper: "NoPaper"
        case .paperJam: "PaperJam"
        case .outOfOrder: "OutOfOrder"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.POIStatus {
    public enum GlobalStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case busy
        case maintenance
        case unreachable
        case other(String)
    }
}

extension Adyen.Cloud.Device.POIStatus {
    public enum PrinterStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case paperLow
        case noPaper
        case paperJam
        case outOfOrder
        case other(String)
    }
}
