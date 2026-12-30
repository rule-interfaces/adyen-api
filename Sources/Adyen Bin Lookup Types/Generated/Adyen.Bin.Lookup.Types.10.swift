import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Bin.Lookup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardBin: Hashable, Sendable, JSON.Coded {
        public var bin: String?
        public var commercial: Bool?
        @Named("fundingSource")
        public var fundingSource: String?
        @Named("fundsAvailability")
        public var fundsAvailability: String?
        @Named("issuerBin")
        public var issuerBin: String?
        @Named("issuingBank")
        public var issuingBank: String?
        @Named("issuingCountry")
        public var issuingCountry: String?
        @Named("issuingCurrency")
        public var issuingCurrency: String?
        @Named("paymentMethod")
        public var paymentMethod: String?
        @Named("payoutEligible")
        public var payoutEligible: String?
        public var summary: String?

        public init(
            bin: String? = nil,
            commercial: Bool? = nil,
            fundingSource: String? = nil,
            fundsAvailability: String? = nil,
            issuerBin: String? = nil,
            issuingBank: String? = nil,
            issuingCountry: String? = nil,
            issuingCurrency: String? = nil,
            paymentMethod: String? = nil,
            payoutEligible: String? = nil,
            summary: String? = nil
        ) {
            self.bin = bin
            self.commercial = commercial
            self.fundingSource = fundingSource
            self.fundsAvailability = fundsAvailability
            self.issuerBin = issuerBin
            self.issuingBank = issuingBank
            self.issuingCountry = issuingCountry
            self.issuingCurrency = issuingCurrency
            self.paymentMethod = paymentMethod
            self.payoutEligible = payoutEligible
            self.summary = summary
        }
    }
}
