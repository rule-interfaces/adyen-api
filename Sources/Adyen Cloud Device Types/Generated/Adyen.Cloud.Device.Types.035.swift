import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputData: Hashable, Sendable, JSON.Coded {
        @Named("Device")
        public var device: Adyen.Cloud.Device.InputData.Device
        @Named("InfoQualify")
        public var infoQualify: Adyen.Cloud.Device.InputData.InfoQualify
        @Named("InputCommand")
        public var inputCommand: Adyen.Cloud.Device.InputData.InputCommand
        @Named("NotifyCardInputFlag")
        public var notifyCardInputFlag: Bool?
        @Named("MaxInputTime")
        public var maxInputTime: Int64?
        @Named("ImmediateResponseFlag")
        public var immediateResponseFlag: Bool?
        @Named("MinLength")
        public var minLength: Int64?
        @Named("MaxLength")
        public var maxLength: Int64?
        @Named("MaxDecimalLength")
        public var maxDecimalLength: Int64?
        @Named("WaitUserValidationFlag")
        public var waitUserValidationFlag: Bool?
        @Named("DefaultInputString")
        public var defaultInputString: String?
        @Named("DefaultLayoutString")
        public var defaultLayoutString: String?
        @Named("StringMask")
        public var stringMask: String?
        @Named("FromRightToLeftFlag")
        public var fromRightToLeftFlag: Bool?
        @Named("MaskCharactersFlag")
        public var maskCharactersFlag: Bool?
        @Named("BeepKeyFlag")
        public var beepKeyFlag: Bool?
        @Named("GlobalCorrectionFlag")
        public var globalCorrectionFlag: Bool?
        @Named("DisableCancelFlag")
        public var disableCancelFlag: Bool?
        @Named("DisableCorrectFlag")
        public var disableCorrectFlag: Bool?
        @Named("DisableValidFlag")
        public var disableValidFlag: Bool?
        @Named("MenuBackFlag")
        public var menuBackFlag: Bool?

        public init(
            device: Adyen.Cloud.Device.InputData.Device,
            infoQualify: Adyen.Cloud.Device.InputData.InfoQualify,
            inputCommand: Adyen.Cloud.Device.InputData.InputCommand,
            notifyCardInputFlag: Bool? = nil,
            maxInputTime: Int64? = nil,
            immediateResponseFlag: Bool? = nil,
            minLength: Int64? = nil,
            maxLength: Int64? = nil,
            maxDecimalLength: Int64? = nil,
            waitUserValidationFlag: Bool? = nil,
            defaultInputString: String? = nil,
            defaultLayoutString: String? = nil,
            stringMask: String? = nil,
            fromRightToLeftFlag: Bool? = nil,
            maskCharactersFlag: Bool? = nil,
            beepKeyFlag: Bool? = nil,
            globalCorrectionFlag: Bool? = nil,
            disableCancelFlag: Bool? = nil,
            disableCorrectFlag: Bool? = nil,
            disableValidFlag: Bool? = nil,
            menuBackFlag: Bool? = nil
        ) {
            self.device = device
            self.infoQualify = infoQualify
            self.inputCommand = inputCommand
            self.notifyCardInputFlag = notifyCardInputFlag
            self.maxInputTime = maxInputTime
            self.immediateResponseFlag = immediateResponseFlag
            self.minLength = minLength
            self.maxLength = maxLength
            self.maxDecimalLength = maxDecimalLength
            self.waitUserValidationFlag = waitUserValidationFlag
            self.defaultInputString = defaultInputString
            self.defaultLayoutString = defaultLayoutString
            self.stringMask = stringMask
            self.fromRightToLeftFlag = fromRightToLeftFlag
            self.maskCharactersFlag = maskCharactersFlag
            self.beepKeyFlag = beepKeyFlag
            self.globalCorrectionFlag = globalCorrectionFlag
            self.disableCancelFlag = disableCancelFlag
            self.disableCorrectFlag = disableCorrectFlag
            self.disableValidFlag = disableValidFlag
            self.menuBackFlag = menuBackFlag
        }
    }
}

extension Adyen.Cloud.Device.InputData.Device {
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

extension Adyen.Cloud.Device.InputData.InfoQualify {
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

extension Adyen.Cloud.Device.InputData.InputCommand {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GetAnyKey": .getAnyKey
            case "GetConfirmation": .getConfirmation
            case "SiteManager": .siteManager
            case "TextString": .textString
            case "DigitString": .digitString
            case "DecimalString": .decimalString
            case "GetFunctionKey": .getFunctionKey
            case "GetMenuEntry": .getMenuEntry
            case "Password": .password
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .getAnyKey: "GetAnyKey"
        case .getConfirmation: "GetConfirmation"
        case .siteManager: "SiteManager"
        case .textString: "TextString"
        case .digitString: "DigitString"
        case .decimalString: "DecimalString"
        case .getFunctionKey: "GetFunctionKey"
        case .getMenuEntry: "GetMenuEntry"
        case .password: "Password"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.InputData {
    public enum Device: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cashierDisplay
        case customerDisplay
        case cashierInput
        case customerInput
        case other(String)
    }
}

extension Adyen.Cloud.Device.InputData {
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

extension Adyen.Cloud.Device.InputData {
    public enum InputCommand: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case getAnyKey
        case getConfirmation
        case siteManager
        case textString
        case digitString
        case decimalString
        case getFunctionKey
        case getMenuEntry
        case password
        case other(String)
    }
}
