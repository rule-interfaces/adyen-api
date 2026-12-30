import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccelResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("networkProcessingMode")
        public var networkProcessingMode: Adyen.Management.AccelResponseInfo.NetworkProcessingMode?
        @Named("processingType")
        public var processingType: Adyen.Management.AccelResponseInfo.ProcessingType?
        @Named("transactionDescription")
        public var transactionDescription: Adyen.Management.TransactionDescriptionResponseInfo?

        public init(
            networkProcessingMode: Adyen.Management.AccelResponseInfo.NetworkProcessingMode? = nil,
            processingType: Adyen.Management.AccelResponseInfo.ProcessingType? = nil,
            transactionDescription: Adyen.Management.TransactionDescriptionResponseInfo? = nil
        ) {
            self.networkProcessingMode = networkProcessingMode
            self.processingType = processingType
            self.transactionDescription = transactionDescription
        }
    }
}

extension Adyen.Management.AccelResponseInfo.NetworkProcessingMode {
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

extension Adyen.Management.AccelResponseInfo.ProcessingType {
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

extension Adyen.Management.AccelResponseInfo {
    public enum NetworkProcessingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auth
        case sale
        case other(String)
    }
}

extension Adyen.Management.AccelResponseInfo {
    public enum ProcessingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billpay
        case ecom
        case pos
        case other(String)
    }
}
