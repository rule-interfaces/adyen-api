import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        @Named("InputCommand")
        public var inputCommand: Adyen.Cloud.Device.Input.InputCommand
        @Named("ConfirmedFlag")
        public var confirmedFlag: Bool?
        @Named("FunctionKey")
        public var functionKey: String?
        @Named("TextInput")
        public var textInput: String?
        @Named("DigitInput")
        public var digitInput: String?
        @Named("Password")
        public var password: IETF.RFC.`4648`.Base64.Bytes?
        @Named("MenuEntryNumber")
        public var menuEntryNumber: [Int64]?

        public init(
            inputCommand: Adyen.Cloud.Device.Input.InputCommand,
            confirmedFlag: Bool? = nil,
            functionKey: String? = nil,
            textInput: String? = nil,
            digitInput: String? = nil,
            password: IETF.RFC.`4648`.Base64.Bytes? = nil,
            menuEntryNumber: [Int64]? = nil
        ) {
            self.inputCommand = inputCommand
            self.confirmedFlag = confirmedFlag
            self.functionKey = functionKey
            self.textInput = textInput
            self.digitInput = digitInput
            self.password = password
            self.menuEntryNumber = menuEntryNumber
        }
    }
}

extension Adyen.Cloud.Device.Input.InputCommand {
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

extension Adyen.Cloud.Device.Input {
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

extension Adyen.Cloud.Device.Input: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "inputCommand": inputCommand as Any,
                "confirmedFlag": confirmedFlag as Any,
                "functionKey": functionKey as Any,
                "textInput": textInput as Any,
                "digitInput": digitInput as Any,
                "password": password.map { _ in "hidden" } as Any,
                "menuEntryNumber": menuEntryNumber as Any,
            ],
            displayStyle: .struct
        )
    }
}
