import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transactions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalCategoryData: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Webhooks.Transactions.InternalCategoryData.TypeValue.`internal`)
        public let type: Adyen.Webhooks.Transactions.InternalCategoryData.TypeValue
        @Named("modificationMerchantReference")
        public var modificationMerchantReference: String?
        @Named("modificationPspReference")
        public var modificationPspReference: String?

        public init(modificationMerchantReference: String? = nil, modificationPspReference: String? = nil) {
            self.modificationMerchantReference = modificationMerchantReference
            self.modificationPspReference = modificationPspReference
            self.type = .`internal`
        }

        private init(type: Adyen.Webhooks.Transactions.InternalCategoryData.TypeValue, modificationMerchantReference: String?, modificationPspReference: String?) {
            self.type = type
            self.modificationMerchantReference = modificationMerchantReference
            self.modificationPspReference = modificationPspReference
        }
    }
}

extension Adyen.Webhooks.Transactions.InternalCategoryData.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Transactions.InternalCategoryData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `internal`
    }
}
