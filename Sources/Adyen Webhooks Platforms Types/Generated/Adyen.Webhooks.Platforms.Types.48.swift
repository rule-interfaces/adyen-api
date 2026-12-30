import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountDetail: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String?
        @Named("accountType")
        public var accountType: String?
        @Named("bankAccountName")
        public var bankAccountName: String?
        @Named("bankAccountReference")
        public var bankAccountReference: String?
        @Named("bankAccountUUID")
        public var bankAccountUuid: String?
        @Named("bankBicSwift")
        public var bankBicSwift: String?
        @Named("bankCity")
        public var bankCity: String?
        @Named("bankCode")
        public var bankCode: String?
        @Named("bankName")
        public var bankName: String?
        @Named("branchCode")
        public var branchCode: String?
        @Named("checkCode")
        public var checkCode: String?
        @Named("countryCode")
        public var countryCode: String?
        @Named("currencyCode")
        public var currencyCode: String?
        public var iban: String?
        @Named("ownerCity")
        public var ownerCity: String?
        @Named("ownerCountryCode")
        public var ownerCountryCode: String?
        @Named("ownerDateOfBirth")
        public var ownerDateOfBirth: String?
        @Named("ownerHouseNumberOrName")
        public var ownerHouseNumberOrName: String?
        @Named("ownerName")
        public var ownerName: String?
        @Named("ownerNationality")
        public var ownerNationality: String?
        @Named("ownerPostalCode")
        public var ownerPostalCode: String?
        @Named("ownerState")
        public var ownerState: String?
        @Named("ownerStreet")
        public var ownerStreet: String?
        @Named("primaryAccount")
        public var primaryAccount: Bool?
        @Named("taxId")
        public var taxId: String?
        @Named("urlForVerification")
        public var urlForVerification: String?

        public init(
            accountNumber: String? = nil,
            accountType: String? = nil,
            bankAccountName: String? = nil,
            bankAccountReference: String? = nil,
            bankAccountUuid: String? = nil,
            bankBicSwift: String? = nil,
            bankCity: String? = nil,
            bankCode: String? = nil,
            bankName: String? = nil,
            branchCode: String? = nil,
            checkCode: String? = nil,
            countryCode: String? = nil,
            currencyCode: String? = nil,
            iban: String? = nil,
            ownerCity: String? = nil,
            ownerCountryCode: String? = nil,
            ownerDateOfBirth: String? = nil,
            ownerHouseNumberOrName: String? = nil,
            ownerName: String? = nil,
            ownerNationality: String? = nil,
            ownerPostalCode: String? = nil,
            ownerState: String? = nil,
            ownerStreet: String? = nil,
            primaryAccount: Bool? = nil,
            taxId: String? = nil,
            urlForVerification: String? = nil
        ) {
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.bankAccountName = bankAccountName
            self.bankAccountReference = bankAccountReference
            self.bankAccountUuid = bankAccountUuid
            self.bankBicSwift = bankBicSwift
            self.bankCity = bankCity
            self.bankCode = bankCode
            self.bankName = bankName
            self.branchCode = branchCode
            self.checkCode = checkCode
            self.countryCode = countryCode
            self.currencyCode = currencyCode
            self.iban = iban
            self.ownerCity = ownerCity
            self.ownerCountryCode = ownerCountryCode
            self.ownerDateOfBirth = ownerDateOfBirth
            self.ownerHouseNumberOrName = ownerHouseNumberOrName
            self.ownerName = ownerName
            self.ownerNationality = ownerNationality
            self.ownerPostalCode = ownerPostalCode
            self.ownerState = ownerState
            self.ownerStreet = ownerStreet
            self.primaryAccount = primaryAccount
            self.taxId = taxId
            self.urlForVerification = urlForVerification
        }
    }
}
