public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaDevice: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: Adyen.Configuration.ScaDevice.TypeValue

        public init(id: String, name: String, type: Adyen.Configuration.ScaDevice.TypeValue) {
            self.id = id
            self.name = name
            self.type = type
        }
    }
}

extension Adyen.Configuration.ScaDevice.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "browser": .browser
            case "ios": .ios
            case "android": .android
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .browser: "browser"
        case .ios: "ios"
        case .android: "android"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.ScaDevice {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case browser
        case ios
        case android
        case other(String)
    }
}
