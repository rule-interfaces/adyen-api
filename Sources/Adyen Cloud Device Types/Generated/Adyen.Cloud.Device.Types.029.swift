import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisplayOutput: Hashable, Sendable, JSON.Coded {
        @Named("Device")
        public var device: Adyen.Cloud.Device.DisplayOutput.Device
        @Named("InfoQualify")
        public var infoQualify: Adyen.Cloud.Device.DisplayOutput.InfoQualify
        @Named("OutputContent")
        public var outputContent: Adyen.Cloud.Device.OutputContent
        @Named("ResponseRequiredFlag")
        public var responseRequiredFlag: Bool?
        @Named("MinimumDisplayTime")
        public var minimumDisplayTime: Int64?
        @Named("MenuEntry")
        public var menuEntry: [Adyen.Cloud.Device.MenuEntry]?
        @Named("OutputSignature")
        public var outputSignature: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            device: Adyen.Cloud.Device.DisplayOutput.Device,
            infoQualify: Adyen.Cloud.Device.DisplayOutput.InfoQualify,
            outputContent: Adyen.Cloud.Device.OutputContent,
            responseRequiredFlag: Bool? = nil,
            minimumDisplayTime: Int64? = nil,
            menuEntry: [Adyen.Cloud.Device.MenuEntry]? = nil,
            outputSignature: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.device = device
            self.infoQualify = infoQualify
            self.outputContent = outputContent
            self.responseRequiredFlag = responseRequiredFlag
            self.minimumDisplayTime = minimumDisplayTime
            self.menuEntry = menuEntry
            self.outputSignature = outputSignature
        }
    }
}

extension Adyen.Cloud.Device.DisplayOutput.Device {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CashierDisplay": .cashierDisplay
            case "CustomerDisplay": .customerDisplay
            case "CashierInput": .cashierInput
            case "CustomerInput": .customerInput
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cashierDisplay: "CashierDisplay"
        case .customerDisplay: "CustomerDisplay"
        case .cashierInput: "CashierInput"
        case .customerInput: "CustomerInput"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.DisplayOutput.InfoQualify {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Status": .status
            case "Error": .error
            case "Display": .display
            case "Sound": .sound
            case "Input": .input
            case "POIReplication": .poiReplication
            case "CustomerAssistance": .customerAssistance
            case "Receipt": .receipt
            case "Document": .document
            case "Voucher": .voucher
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .status: "Status"
        case .error: "Error"
        case .display: "Display"
        case .sound: "Sound"
        case .input: "Input"
        case .poiReplication: "POIReplication"
        case .customerAssistance: "CustomerAssistance"
        case .receipt: "Receipt"
        case .document: "Document"
        case .voucher: "Voucher"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.DisplayOutput {
    public enum Device: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cashierDisplay
        case customerDisplay
        case cashierInput
        case customerInput
        case other(String)
    }
}

extension Adyen.Cloud.Device.DisplayOutput {
    public enum InfoQualify: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case status
        case error
        case display
        case sound
        case input
        case poiReplication
        case customerAssistance
        case receipt
        case document
        case voucher
        case other(String)
    }
}
