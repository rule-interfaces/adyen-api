import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessDetails: Hashable, Sendable, JSON.Coded {
        @Named("doingBusinessAs")
        public var doingBusinessAs: String?
        @Named("legalBusinessName")
        public var legalBusinessName: String?
        @Named("listedUltimateParentCompany")
        public var listedUltimateParentCompany: [Adyen.Webhooks.Platforms.UltimateParentCompany]?
        @Named("registrationNumber")
        public var registrationNumber: String?
        public var shareholders: [Adyen.Webhooks.Platforms.ShareholderContact]?
        public var signatories: [Adyen.Webhooks.Platforms.SignatoryContact]?
        @Named("stockExchange")
        public var stockExchange: String?
        @Named("stockNumber")
        public var stockNumber: String?
        @Named("stockTicker")
        public var stockTicker: String?
        @Named("taxId")
        public var taxId: String?

        public init(
            doingBusinessAs: String? = nil,
            legalBusinessName: String? = nil,
            listedUltimateParentCompany: [Adyen.Webhooks.Platforms.UltimateParentCompany]? = nil,
            registrationNumber: String? = nil,
            shareholders: [Adyen.Webhooks.Platforms.ShareholderContact]? = nil,
            signatories: [Adyen.Webhooks.Platforms.SignatoryContact]? = nil,
            stockExchange: String? = nil,
            stockNumber: String? = nil,
            stockTicker: String? = nil,
            taxId: String? = nil
        ) {
            self.doingBusinessAs = doingBusinessAs
            self.legalBusinessName = legalBusinessName
            self.listedUltimateParentCompany = listedUltimateParentCompany
            self.registrationNumber = registrationNumber
            self.shareholders = shareholders
            self.signatories = signatories
            self.stockExchange = stockExchange
            self.stockNumber = stockNumber
            self.stockTicker = stockTicker
            self.taxId = taxId
        }
    }
}
