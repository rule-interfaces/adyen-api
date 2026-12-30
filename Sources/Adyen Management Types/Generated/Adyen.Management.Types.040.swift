import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceiptOptions: Hashable, Sendable, JSON.Coded {
        @Named("headerLine1")
        public var headerLine1: String?
        @Named("headerLine1Format")
        public var headerLine1Format: Adyen.Management.ReceiptOptions.HeaderLine1Format?
        @Named("headerLine2")
        public var headerLine2: String?
        @Named("headerLine2Format")
        public var headerLine2Format: Adyen.Management.ReceiptOptions.HeaderLine2Format?
        public var logo: String?
        @Named("promptBeforePrinting")
        public var promptBeforePrinting: Bool?
        @Named("qrCodeData")
        public var qrCodeData: String?

        public init(
            headerLine1: String? = nil,
            headerLine1Format: Adyen.Management.ReceiptOptions.HeaderLine1Format? = nil,
            headerLine2: String? = nil,
            headerLine2Format: Adyen.Management.ReceiptOptions.HeaderLine2Format? = nil,
            logo: String? = nil,
            promptBeforePrinting: Bool? = nil,
            qrCodeData: String? = nil
        ) {
            self.headerLine1 = headerLine1
            self.headerLine1Format = headerLine1Format
            self.headerLine2 = headerLine2
            self.headerLine2Format = headerLine2Format
            self.logo = logo
            self.promptBeforePrinting = promptBeforePrinting
            self.qrCodeData = qrCodeData
        }
    }
}

extension Adyen.Management.ReceiptOptions.HeaderLine1Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "normal": .normal
            case "emphasis": .emphasis
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "normal"
        case .emphasis: "emphasis"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.ReceiptOptions.HeaderLine2Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "normal": .normal
            case "emphasis": .emphasis
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "normal"
        case .emphasis: "emphasis"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.ReceiptOptions {
    public enum HeaderLine1Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case emphasis
        case other(String)
    }
}

extension Adyen.Management.ReceiptOptions {
    public enum HeaderLine2Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case emphasis
        case other(String)
    }
}
