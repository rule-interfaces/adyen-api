import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputContent: Hashable, Sendable, JSON.Coded {
        @Named("OutputFormat")
        public var outputFormat: Adyen.Cloud.Device.OutputContent.OutputFormat
        @Named("PredefinedContent")
        public var predefinedContent: Adyen.Cloud.Device.PredefinedContent?
        @Named("OutputText")
        public var outputText: [Adyen.Cloud.Device.OutputText]?
        @Named("OutputXHTML")
        public var outputXhtml: IETF.RFC.`4648`.Base64.Bytes?
        @Named("OutputBarcode")
        public var outputBarcode: Adyen.Cloud.Device.OutputBarcode?

        public init(
            outputFormat: Adyen.Cloud.Device.OutputContent.OutputFormat,
            predefinedContent: Adyen.Cloud.Device.PredefinedContent? = nil,
            outputText: [Adyen.Cloud.Device.OutputText]? = nil,
            outputXhtml: IETF.RFC.`4648`.Base64.Bytes? = nil,
            outputBarcode: Adyen.Cloud.Device.OutputBarcode? = nil
        ) {
            self.outputFormat = outputFormat
            self.predefinedContent = predefinedContent
            self.outputText = outputText
            self.outputXhtml = outputXhtml
            self.outputBarcode = outputBarcode
        }
    }
}

extension Adyen.Cloud.Device.OutputContent.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MessageRef": .messageRef
            case "Text": .text
            case "XHTML": .xhtml
            case "BarCode": .barCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .messageRef: "MessageRef"
        case .text: "Text"
        case .xhtml: "XHTML"
        case .barCode: "BarCode"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.OutputContent {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case messageRef
        case text
        case xhtml
        case barCode
        case other(String)
    }
}
