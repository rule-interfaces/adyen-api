import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemDetailLine: Hashable, Sendable, JSON.Coded {
        @Named("commodityCode")
        public var commodityCode: String?
        public var description: String?
        @Named("discountAmount")
        public var discountAmount: Int64?
        @Named("productCode")
        public var productCode: String?
        public var quantity: Int64?
        @Named("totalAmount")
        public var totalAmount: Int64?
        @Named("unitOfMeasure")
        public var unitOfMeasure: String?
        @Named("unitPrice")
        public var unitPrice: Int64?

        public init(
            commodityCode: String? = nil,
            description: String? = nil,
            discountAmount: Int64? = nil,
            productCode: String? = nil,
            quantity: Int64? = nil,
            totalAmount: Int64? = nil,
            unitOfMeasure: String? = nil,
            unitPrice: Int64? = nil
        ) {
            self.commodityCode = commodityCode
            self.description = description
            self.discountAmount = discountAmount
            self.productCode = productCode
            self.quantity = quantity
            self.totalAmount = totalAmount
            self.unitOfMeasure = unitOfMeasure
            self.unitPrice = unitPrice
        }
    }
}
