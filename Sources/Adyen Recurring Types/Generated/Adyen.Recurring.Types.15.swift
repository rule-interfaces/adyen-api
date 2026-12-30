import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Recurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        @Named("bankAccountNumber")
        public var bankAccountNumber: String?
        @Named("bankCity")
        public var bankCity: String?
        @Named("bankLocationId")
        public var bankLocationId: String?
        @Named("bankName")
        public var bankName: String?
        public var bic: String?
        @Named("countryCode")
        public var countryCode: String?
        public var iban: String?
        @Named("ownerName")
        public var ownerName: String?
        @Named("taxId")
        public var taxId: String?

        public init(
            bankAccountNumber: String? = nil,
            bankCity: String? = nil,
            bankLocationId: String? = nil,
            bankName: String? = nil,
            bic: String? = nil,
            countryCode: String? = nil,
            iban: String? = nil,
            ownerName: String? = nil,
            taxId: String? = nil
        ) {
            self.bankAccountNumber = bankAccountNumber
            self.bankCity = bankCity
            self.bankLocationId = bankLocationId
            self.bankName = bankName
            self.bic = bic
            self.countryCode = countryCode
            self.iban = iban
            self.ownerName = ownerName
            self.taxId = taxId
        }
    }
}
