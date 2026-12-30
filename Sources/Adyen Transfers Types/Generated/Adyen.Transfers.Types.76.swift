import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingTransactionData: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Transfers.IssuingTransactionData.TypeValue
        @Named("captureCycleId")
        public var captureCycleId: String?

        public init(captureCycleId: String? = nil) {
            self.captureCycleId = captureCycleId
            self.type = .issuingTransactionData
        }

        private init(type: Adyen.Transfers.IssuingTransactionData.TypeValue, captureCycleId: String?) {
            self.type = type
            self.captureCycleId = captureCycleId
        }
    }
}

extension Adyen.Transfers.IssuingTransactionData.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Transfers.IssuingTransactionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuingTransactionData
    }
}
