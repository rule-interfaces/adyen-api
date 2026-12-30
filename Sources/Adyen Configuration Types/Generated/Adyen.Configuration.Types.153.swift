public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WalletProviderDeviceType: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: [Adyen.Configuration.WalletProviderDeviceType.Value]?

        public init(operation: String, value: [Adyen.Configuration.WalletProviderDeviceType.Value]? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}

extension Adyen.Configuration.WalletProviderDeviceType.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARD": .card
            case "MOBILE_PHONE": .mobilePhone
            case "OTHER": .other
            case "PC": .pc
            case "TABLET_OR_EREADER": .tabletOrEreader
            case "UNKNOWN": .unknown
            case "WATCH_OR_WRISTBAND": .watchOrWristband
            case "WEARABLE": .wearable
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "CARD"
        case .mobilePhone: "MOBILE_PHONE"
        case .other: "OTHER"
        case .pc: "PC"
        case .tabletOrEreader: "TABLET_OR_EREADER"
        case .unknown: "UNKNOWN"
        case .watchOrWristband: "WATCH_OR_WRISTBAND"
        case .wearable: "WEARABLE"
        case .otherValue(let value): value
        }
    }
}

extension Adyen.Configuration.WalletProviderDeviceType {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case mobilePhone
        case other
        case pc
        case tabletOrEreader
        case unknown
        case watchOrWristband
        case wearable
        case otherValue(String)
    }
}
