import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionPatchLineItem: Hashable, Sendable, JSON.Coded {
        @Named("amountExcludingTax")
        public var amountExcludingTax: Int64?
        @Named("amountIncludingTax")
        public var amountIncludingTax: Int64?
        public var brand: String?
        public var color: String?
        public var description: String?
        public var id: String?
        @Named("imageUrl")
        public var imageUrl: String?
        @Named("itemCategory")
        public var itemCategory: String?
        public var manufacturer: String?
        @Named("marketplaceSellerId")
        public var marketplaceSellerId: String?
        @Named("productUrl")
        public var productUrl: String?
        public var quantity: Int64?
        @Named("receiverEmail")
        public var receiverEmail: String?
        @Named("returnShippingCompany")
        public var returnShippingCompany: String?
        @Named("returnTrackingNumber")
        public var returnTrackingNumber: String?
        @Named("returnTrackingUri")
        public var returnTrackingUri: String?
        @Named("riskCategory")
        public var riskCategory: String?
        @Named("shippingCompany")
        public var shippingCompany: String?
        @Named("shippingMethod")
        public var shippingMethod: String?
        public var size: String?
        public var sku: String?
        @Named("taxAmount")
        public var taxAmount: Int64?
        @Named("taxPercentage")
        public var taxPercentage: Int64?
        @Named("trackingNumber")
        public var trackingNumber: String?
        @Named("trackingUri")
        public var trackingUri: String?
        public var upc: String?

        public init(
            amountExcludingTax: Int64? = nil,
            amountIncludingTax: Int64? = nil,
            brand: String? = nil,
            color: String? = nil,
            description: String? = nil,
            id: String? = nil,
            imageUrl: String? = nil,
            itemCategory: String? = nil,
            manufacturer: String? = nil,
            marketplaceSellerId: String? = nil,
            productUrl: String? = nil,
            quantity: Int64? = nil,
            receiverEmail: String? = nil,
            returnShippingCompany: String? = nil,
            returnTrackingNumber: String? = nil,
            returnTrackingUri: String? = nil,
            riskCategory: String? = nil,
            shippingCompany: String? = nil,
            shippingMethod: String? = nil,
            size: String? = nil,
            sku: String? = nil,
            taxAmount: Int64? = nil,
            taxPercentage: Int64? = nil,
            trackingNumber: String? = nil,
            trackingUri: String? = nil,
            upc: String? = nil
        ) {
            self.amountExcludingTax = amountExcludingTax
            self.amountIncludingTax = amountIncludingTax
            self.brand = brand
            self.color = color
            self.description = description
            self.id = id
            self.imageUrl = imageUrl
            self.itemCategory = itemCategory
            self.manufacturer = manufacturer
            self.marketplaceSellerId = marketplaceSellerId
            self.productUrl = productUrl
            self.quantity = quantity
            self.receiverEmail = receiverEmail
            self.returnShippingCompany = returnShippingCompany
            self.returnTrackingNumber = returnTrackingNumber
            self.returnTrackingUri = returnTrackingUri
            self.riskCategory = riskCategory
            self.shippingCompany = shippingCompany
            self.shippingMethod = shippingMethod
            self.size = size
            self.sku = sku
            self.taxAmount = taxAmount
            self.taxPercentage = taxPercentage
            self.trackingNumber = trackingNumber
            self.trackingUri = trackingUri
            self.upc = upc
        }
    }
}
