import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceRenderOptions: Hashable, Sendable, JSON.Coded {
        @Named("sdkInterface")
        public var sdkInterface: Adyen.Checkout.DeviceRenderOptions.SdkInterface?
        @Named("sdkUiType")
        public var sdkUiType: [Adyen.Checkout.DeviceRenderOptions.SdkUiType]?

        public init(sdkInterface: Adyen.Checkout.DeviceRenderOptions.SdkInterface? = nil, sdkUiType: [Adyen.Checkout.DeviceRenderOptions.SdkUiType]? = nil) {
            self.sdkInterface = sdkInterface
            self.sdkUiType = sdkUiType
        }
    }
}

extension Adyen.Checkout.DeviceRenderOptions.SdkInterface {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "native": .native
            case "html": .html
            case "both": .both
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .native: "native"
        case .html: "html"
        case .both: "both"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.DeviceRenderOptions.SdkUiType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "multiSelect": .multiSelect
            case "otherHtml": .otherHtml
            case "outOfBand": .outOfBand
            case "singleSelect": .singleSelect
            case "text": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .multiSelect: "multiSelect"
        case .otherHtml: "otherHtml"
        case .outOfBand: "outOfBand"
        case .singleSelect: "singleSelect"
        case .text: "text"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.DeviceRenderOptions {
    public enum SdkInterface: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case native
        case html
        case both
        case other(String)
    }
}

extension Adyen.Checkout.DeviceRenderOptions {
    public enum SdkUiType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case multiSelect
        case otherHtml
        case outOfBand
        case singleSelect
        case text
        case other(String)
    }
}
