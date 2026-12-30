import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessDetails: Hashable, Sendable, JSON.Coded {
        @Named("doingBusinessAs")
        public var doingBusinessAs: String?
        @Named("legalBusinessName")
        public var legalBusinessName: String?
        @Named("listedUltimateParentCompany")
        public var listedUltimateParentCompany: [Adyen.Platforms.Account.UltimateParentCompany]?
        @Named("registrationNumber")
        public var registrationNumber: String?
        public var shareholders: [Adyen.Platforms.Account.ShareholderContact]?
        public var signatories: [Adyen.Platforms.Account.SignatoryContact]?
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
            listedUltimateParentCompany: [Adyen.Platforms.Account.UltimateParentCompany]? = nil,
            registrationNumber: String? = nil,
            shareholders: [Adyen.Platforms.Account.ShareholderContact]? = nil,
            signatories: [Adyen.Platforms.Account.SignatoryContact]? = nil,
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
