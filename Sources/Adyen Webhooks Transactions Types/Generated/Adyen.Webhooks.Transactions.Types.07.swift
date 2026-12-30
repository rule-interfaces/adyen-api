import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transactions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferView: Hashable, Sendable, JSON.Coded {
        public var reference: String
        @Named("categoryData")
        public var categoryData: Adyen.Webhooks.Transactions.TransferView.CategoryData?
        public var id: String?

        public init(reference: String, categoryData: Adyen.Webhooks.Transactions.TransferView.CategoryData? = nil, id: String? = nil) {
            self.reference = reference
            self.categoryData = categoryData
            self.id = id
        }
    }
}

extension Adyen.Webhooks.Transactions.TransferView.CategoryData {
    public static var coder: Adyen.Webhooks.Transactions.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("bank") { return .bankCategoryData(try Adyen.Webhooks.Transactions.BankCategoryData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("internal") { return .internalCategoryData(try Adyen.Webhooks.Transactions.InternalCategoryData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("issuedCard") { return .issuedCard(try Adyen.Webhooks.Transactions.IssuedCard.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("platformPayment") { return .platformPayment(try Adyen.Webhooks.Transactions.PlatformPayment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bankCategoryData(let value): try Adyen.Webhooks.Transactions.BankCategoryData.coder.json(value)
                case .internalCategoryData(let value): try Adyen.Webhooks.Transactions.InternalCategoryData.coder.json(value)
                case .issuedCard(let value): try Adyen.Webhooks.Transactions.IssuedCard.coder.json(value)
                case .platformPayment(let value): try Adyen.Webhooks.Transactions.PlatformPayment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Adyen.Webhooks.Transactions.TransferView {
    public enum CategoryData: Hashable, Sendable, JSON.Coded {
        indirect case bankCategoryData(Adyen.Webhooks.Transactions.BankCategoryData)
        indirect case internalCategoryData(Adyen.Webhooks.Transactions.InternalCategoryData)
        indirect case issuedCard(Adyen.Webhooks.Transactions.IssuedCard)
        indirect case platformPayment(Adyen.Webhooks.Transactions.PlatformPayment)
        case other(JSON)
    }
}
