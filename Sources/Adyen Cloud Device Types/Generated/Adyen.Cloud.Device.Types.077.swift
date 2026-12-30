import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentReceipt: Hashable, Sendable, JSON.Coded {
        @Named("DocumentQualifier")
        public var documentQualifier: Adyen.Cloud.Device.PaymentReceipt.DocumentQualifier
        @Named("OutputContent")
        public var outputContent: Adyen.Cloud.Device.OutputContent
        @Named("IntegratedPrintFlag")
        public var integratedPrintFlag: Bool?
        @Named("RequiredSignatureFlag")
        public var requiredSignatureFlag: Bool?

        public init(
            documentQualifier: Adyen.Cloud.Device.PaymentReceipt.DocumentQualifier,
            outputContent: Adyen.Cloud.Device.OutputContent,
            integratedPrintFlag: Bool? = nil,
            requiredSignatureFlag: Bool? = nil
        ) {
            self.documentQualifier = documentQualifier
            self.outputContent = outputContent
            self.integratedPrintFlag = integratedPrintFlag
            self.requiredSignatureFlag = requiredSignatureFlag
        }
    }
}

extension Adyen.Cloud.Device.PaymentReceipt.DocumentQualifier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SaleReceipt": .saleReceipt
            case "CashierReceipt": .cashierReceipt
            case "CustomerReceipt": .customerReceipt
            case "Document": .document
            case "Voucher": .voucher
            case "Journal": .journal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .saleReceipt: "SaleReceipt"
        case .cashierReceipt: "CashierReceipt"
        case .customerReceipt: "CustomerReceipt"
        case .document: "Document"
        case .voucher: "Voucher"
        case .journal: "Journal"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.PaymentReceipt {
    public enum DocumentQualifier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saleReceipt
        case cashierReceipt
        case customerReceipt
        case document
        case voucher
        case journal
        case other(String)
    }
}
