public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntryModesRestriction: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: [Adyen.Configuration.EntryModesRestriction.Value]?

        public init(operation: String, value: [Adyen.Configuration.EntryModesRestriction.Value]? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}

extension Adyen.Configuration.EntryModesRestriction.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "barcode": .barcode
            case "chip": .chip
            case "cof": .cof
            case "contactless": .contactless
            case "magstripe": .magstripe
            case "manual": .manual
            case "ocr": .ocr
            case "server": .server
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .barcode: "barcode"
        case .chip: "chip"
        case .cof: "cof"
        case .contactless: "contactless"
        case .magstripe: "magstripe"
        case .manual: "manual"
        case .ocr: "ocr"
        case .server: "server"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.EntryModesRestriction {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case barcode
        case chip
        case cof
        case contactless
        case magstripe
        case manual
        case ocr
        case server
        case unknown
        case other(String)
    }
}
