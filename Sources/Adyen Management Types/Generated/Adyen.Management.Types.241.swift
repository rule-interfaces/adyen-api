import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PulseResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("networkProcessingMode")
        public var networkProcessingMode: Adyen.Management.PulseResponseInfo.NetworkProcessingMode?
        @Named("processingType")
        public var processingType: Adyen.Management.PulseResponseInfo.ProcessingType?
        @Named("transactionDescription")
        public var transactionDescription: Adyen.Management.TransactionDescriptionResponseInfo?

        public init(
            networkProcessingMode: Adyen.Management.PulseResponseInfo.NetworkProcessingMode? = nil,
            processingType: Adyen.Management.PulseResponseInfo.ProcessingType? = nil,
            transactionDescription: Adyen.Management.TransactionDescriptionResponseInfo? = nil
        ) {
            self.networkProcessingMode = networkProcessingMode
            self.processingType = processingType
            self.transactionDescription = transactionDescription
        }
    }
}

extension Adyen.Management.PulseResponseInfo.NetworkProcessingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auth": .auth
            case "sale": .sale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auth: "auth"
        case .sale: "sale"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.PulseResponseInfo.ProcessingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "billpay": .billpay
            case "ecom": .ecom
            case "pos": .pos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billpay: "billpay"
        case .ecom: "ecom"
        case .pos: "pos"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.PulseResponseInfo {
    public enum NetworkProcessingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auth
        case sale
        case other(String)
    }
}

extension Adyen.Management.PulseResponseInfo {
    public enum ProcessingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billpay
        case ecom
        case pos
        case other(String)
    }
}
