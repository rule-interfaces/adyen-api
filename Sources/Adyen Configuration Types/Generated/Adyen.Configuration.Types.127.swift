import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Device: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String?
        public var type: Adyen.Configuration.Device.TypeValue?

        public init(id: String? = nil, name: String? = nil, paymentInstrumentId: String? = nil, type: Adyen.Configuration.Device.TypeValue? = nil) {
            self.id = id
            self.name = name
            self.paymentInstrumentId = paymentInstrumentId
            self.type = type
        }
    }
}

extension Adyen.Configuration.Device.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ios": .ios
            case "android": .android
            case "browser": .browser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ios: "ios"
        case .android: "android"
        case .browser: "browser"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.Device {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ios
        case android
        case browser
        case other(String)
    }
}
