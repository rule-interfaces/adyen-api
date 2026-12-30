import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferView: Hashable, Sendable, JSON.Coded {
        public var reference: String
        @Named("categoryData")
        public var categoryData: Adyen.Transfers.TransferView.CategoryData?
        public var id: String?

        public init(reference: String, categoryData: Adyen.Transfers.TransferView.CategoryData? = nil, id: String? = nil) {
            self.reference = reference
            self.categoryData = categoryData
            self.id = id
        }
    }
}

extension Adyen.Transfers.TransferView.CategoryData {
    public static var coder: Adyen.Transfers.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("bank") { return .bankCategoryData(try Adyen.Transfers.BankCategoryData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("internal") { return .internalCategoryData(try Adyen.Transfers.InternalCategoryData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("issuedCard") { return .issuedCard(try Adyen.Transfers.IssuedCard.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("platformPayment") { return .platformPayment(try Adyen.Transfers.PlatformPayment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bankCategoryData(let value): try Adyen.Transfers.BankCategoryData.coder.json(value)
                case .internalCategoryData(let value): try Adyen.Transfers.InternalCategoryData.coder.json(value)
                case .issuedCard(let value): try Adyen.Transfers.IssuedCard.coder.json(value)
                case .platformPayment(let value): try Adyen.Transfers.PlatformPayment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Adyen.Transfers.TransferView {
    public enum CategoryData: Hashable, Sendable, JSON.Coded {
        indirect case bankCategoryData(Adyen.Transfers.BankCategoryData)
        indirect case internalCategoryData(Adyen.Transfers.InternalCategoryData)
        indirect case issuedCard(Adyen.Transfers.IssuedCard)
        indirect case platformPayment(Adyen.Transfers.PlatformPayment)
        case other(JSON)
    }
}
