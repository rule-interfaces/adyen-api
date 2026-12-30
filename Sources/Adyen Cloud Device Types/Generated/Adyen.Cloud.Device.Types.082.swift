import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputResult: Hashable, Sendable, JSON.Coded {
        @Named("Device")
        public var device: Adyen.Cloud.Device.OutputResult.Device
        @Named("InfoQualify")
        public var infoQualify: Adyen.Cloud.Device.OutputResult.InfoQualify
        @Named("Response")
        public var response: Adyen.Cloud.Device.Response

        public init(device: Adyen.Cloud.Device.OutputResult.Device, infoQualify: Adyen.Cloud.Device.OutputResult.InfoQualify, response: Adyen.Cloud.Device.Response) {
            self.device = device
            self.infoQualify = infoQualify
            self.response = response
        }
    }
}

extension Adyen.Cloud.Device.OutputResult.Device {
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

extension Adyen.Cloud.Device.OutputResult.InfoQualify {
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

extension Adyen.Cloud.Device.OutputResult {
    public enum Device: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cashierDisplay
        case customerDisplay
        case cashierInput
        case customerInput
        case other(String)
    }
}

extension Adyen.Cloud.Device.OutputResult {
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
