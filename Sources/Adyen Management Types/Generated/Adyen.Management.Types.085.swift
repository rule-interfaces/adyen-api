import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccelInfo: Hashable, Sendable, JSON.Coded {
        @Named("processingType")
        public var processingType: Adyen.Management.AccelInfo.ProcessingType?
        @Named("transactionDescription")
        public var transactionDescription: Adyen.Management.TransactionDescriptionInfo?

        public init(processingType: Adyen.Management.AccelInfo.ProcessingType? = nil, transactionDescription: Adyen.Management.TransactionDescriptionInfo? = nil) {
            self.processingType = processingType
            self.transactionDescription = transactionDescription
        }
    }
}

extension Adyen.Management.AccelInfo.ProcessingType {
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

extension Adyen.Management.AccelInfo {
    public enum ProcessingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billpay
        case ecom
        case pos
        case other(String)
    }
}
