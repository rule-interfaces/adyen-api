import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputText: Hashable, Sendable, JSON.Coded {
        @Named("Text")
        public var text: String
        @Named("CharacterSet")
        public var characterSet: Int64?
        @Named("StartRow")
        public var startRow: Int64?
        @Named("StartColumn")
        public var startColumn: Int64?
        @Named("CharacterWidth")
        public var characterWidth: Adyen.Cloud.Device.OutputText.CharacterWidth?
        @Named("CharacterHeight")
        public var characterHeight: Adyen.Cloud.Device.OutputText.CharacterHeight?
        @Named("CharacterStyle")
        public var characterStyle: Adyen.Cloud.Device.OutputText.CharacterStyle?
        @Named("Alignment")
        public var alignment: Adyen.Cloud.Device.OutputText.Alignment?
        @Named("EndOfLineFlag")
        public var endOfLineFlag: Bool?

        public init(
            text: String,
            characterSet: Int64? = nil,
            startRow: Int64? = nil,
            startColumn: Int64? = nil,
            characterWidth: Adyen.Cloud.Device.OutputText.CharacterWidth? = nil,
            characterHeight: Adyen.Cloud.Device.OutputText.CharacterHeight? = nil,
            characterStyle: Adyen.Cloud.Device.OutputText.CharacterStyle? = nil,
            alignment: Adyen.Cloud.Device.OutputText.Alignment? = nil,
            endOfLineFlag: Bool? = nil
        ) {
            self.text = text
            self.characterSet = characterSet
            self.startRow = startRow
            self.startColumn = startColumn
            self.characterWidth = characterWidth
            self.characterHeight = characterHeight
            self.characterStyle = characterStyle
            self.alignment = alignment
            self.endOfLineFlag = endOfLineFlag
        }
    }
}

extension Adyen.Cloud.Device.OutputText.CharacterWidth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SingleWidth": .singleWidth
            case "DoubleWidth": .doubleWidth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .singleWidth: "SingleWidth"
        case .doubleWidth: "DoubleWidth"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.OutputText.CharacterHeight {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SingleHeight": .singleHeight
            case "DoubleHeight": .doubleHeight
            case "HalfHeight": .halfHeight
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .singleHeight: "SingleHeight"
        case .doubleHeight: "DoubleHeight"
        case .halfHeight: "HalfHeight"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.OutputText.CharacterStyle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Normal": .normal
            case "Bold": .bold
            case "Italic": .italic
            case "Underline": .underline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "Normal"
        case .bold: "Bold"
        case .italic: "Italic"
        case .underline: "Underline"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.OutputText.Alignment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Left": .left
            case "Right": .right
            case "Centred": .centred
            case "Justified": .justified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .left: "Left"
        case .right: "Right"
        case .centred: "Centred"
        case .justified: "Justified"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.OutputText {
    public enum CharacterWidth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case singleWidth
        case doubleWidth
        case other(String)
    }
}

extension Adyen.Cloud.Device.OutputText {
    public enum CharacterHeight: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case singleHeight
        case doubleHeight
        case halfHeight
        case other(String)
    }
}

extension Adyen.Cloud.Device.OutputText {
    public enum CharacterStyle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case bold
        case italic
        case underline
        case other(String)
    }
}

extension Adyen.Cloud.Device.OutputText {
    public enum Alignment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case centred
        case justified
        case other(String)
    }
}
