import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merchant: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Adyen.Management.MerchantLinks?
        @Named("captureDelay")
        public var captureDelay: String?
        @Named("companyId")
        public var companyId: String?
        @Named("dataCenters")
        public var dataCenters: [Adyen.Management.DataCenter]?
        @Named("defaultShopperInteraction")
        public var defaultShopperInteraction: String?
        public var description: String?
        public var id: String?
        @Named("merchantCity")
        public var merchantCity: String?
        public var name: String?
        @Named("pricingPlan")
        public var pricingPlan: String?
        @Named("primarySettlementCurrency")
        public var primarySettlementCurrency: String?
        public var reference: String?
        @Named("shopWebAddress")
        public var shopWebAddress: String?
        public var status: String?

        public init(
            links: Adyen.Management.MerchantLinks? = nil,
            captureDelay: String? = nil,
            companyId: String? = nil,
            dataCenters: [Adyen.Management.DataCenter]? = nil,
            defaultShopperInteraction: String? = nil,
            description: String? = nil,
            id: String? = nil,
            merchantCity: String? = nil,
            name: String? = nil,
            pricingPlan: String? = nil,
            primarySettlementCurrency: String? = nil,
            reference: String? = nil,
            shopWebAddress: String? = nil,
            status: String? = nil
        ) {
            self.links = links
            self.captureDelay = captureDelay
            self.companyId = companyId
            self.dataCenters = dataCenters
            self.defaultShopperInteraction = defaultShopperInteraction
            self.description = description
            self.id = id
            self.merchantCity = merchantCity
            self.name = name
            self.pricingPlan = pricingPlan
            self.primarySettlementCurrency = primarySettlementCurrency
            self.reference = reference
            self.shopWebAddress = shopWebAddress
            self.status = status
        }
    }
}
