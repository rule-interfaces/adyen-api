import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Notification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldType: Hashable, Sendable, JSON.Coded {
        public var field: String?
        @Named("fieldName")
        public var fieldName: Adyen.Platforms.Notification.FieldType.FieldName?
        @Named("shareholderCode")
        public var shareholderCode: String?

        public init(field: String? = nil, fieldName: Adyen.Platforms.Notification.FieldType.FieldName? = nil, shareholderCode: String? = nil) {
            self.field = field
            self.fieldName = fieldName
            self.shareholderCode = shareholderCode
        }
    }
}

extension Adyen.Platforms.Notification.FieldType.FieldName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accountCode": .accountCode
            case "accountHolderCode": .accountHolderCode
            case "accountHolderDetails": .accountHolderDetails
            case "accountNumber": .accountNumber
            case "accountStateType": .accountStateType
            case "accountStatus": .accountStatus
            case "accountType": .accountType
            case "address": .address
            case "balanceAccount": .balanceAccount
            case "balanceAccountActive": .balanceAccountActive
            case "balanceAccountCode": .balanceAccountCode
            case "balanceAccountId": .balanceAccountId
            case "bankAccount": .bankAccount
            case "bankAccountCode": .bankAccountCode
            case "bankAccountName": .bankAccountName
            case "bankAccountUUID": .bankAccountUuid
            case "bankBicSwift": .bankBicSwift
            case "bankCity": .bankCity
            case "bankCode": .bankCode
            case "bankName": .bankName
            case "bankStatement": .bankStatement
            case "branchCode": .branchCode
            case "businessContact": .businessContact
            case "cardToken": .cardToken
            case "checkCode": .checkCode
            case "city": .city
            case "companyRegistration": .companyRegistration
            case "constitutionalDocument": .constitutionalDocument
            case "controller": .controller
            case "country": .country
            case "countryCode": .countryCode
            case "currency": .currency
            case "currencyCode": .currencyCode
            case "dateOfBirth": .dateOfBirth
            case "description": .description
            case "destinationAccountCode": .destinationAccountCode
            case "document": .document
            case "documentContent": .documentContent
            case "documentExpirationDate": .documentExpirationDate
            case "documentIssuerCountry": .documentIssuerCountry
            case "documentIssuerState": .documentIssuerState
            case "documentName": .documentName
            case "documentNumber": .documentNumber
            case "documentType": .documentType
            case "doingBusinessAs": .doingBusinessAs
            case "drivingLicence": .drivingLicence
            case "drivingLicenceBack": .drivingLicenceBack
            case "drivingLicenceFront": .drivingLicenceFront
            case "drivingLicense": .drivingLicense
            case "email": .email
            case "firstName": .firstName
            case "formType": .formType
            case "fullPhoneNumber": .fullPhoneNumber
            case "gender": .gender
            case "hopWebserviceUser": .hopWebserviceUser
            case "houseNumberOrName": .houseNumberOrName
            case "iban": .iban
            case "idCard": .idCard
            case "idCardBack": .idCardBack
            case "idCardFront": .idCardFront
            case "idNumber": .idNumber
            case "identityDocument": .identityDocument
            case "individualDetails": .individualDetails
            case "infix": .infix
            case "jobTitle": .jobTitle
            case "lastName": .lastName
            case "lastReviewDate": .lastReviewDate
            case "legalArrangement": .legalArrangement
            case "legalArrangementCode": .legalArrangementCode
            case "legalArrangementEntity": .legalArrangementEntity
            case "legalArrangementEntityCode": .legalArrangementEntityCode
            case "legalArrangementLegalForm": .legalArrangementLegalForm
            case "legalArrangementMember": .legalArrangementMember
            case "legalArrangementMembers": .legalArrangementMembers
            case "legalArrangementName": .legalArrangementName
            case "legalArrangementReference": .legalArrangementReference
            case "legalArrangementRegistrationNumber": .legalArrangementRegistrationNumber
            case "legalArrangementTaxNumber": .legalArrangementTaxNumber
            case "legalArrangementType": .legalArrangementType
            case "legalBusinessName": .legalBusinessName
            case "legalEntity": .legalEntity
            case "legalEntityType": .legalEntityType
            case "linkedViasVirtualAccount": .linkedViasVirtualAccount
            case "logo": .logo
            case "merchantAccount": .merchantAccount
            case "merchantCategoryCode": .merchantCategoryCode
            case "merchantHouseNumber": .merchantHouseNumber
            case "merchantReference": .merchantReference
            case "microDeposit": .microDeposit
            case "name": .name
            case "nationality": .nationality
            case "originalReference": .originalReference
            case "ownerCity": .ownerCity
            case "ownerCountryCode": .ownerCountryCode
            case "ownerDateOfBirth": .ownerDateOfBirth
            case "ownerHouseNumberOrName": .ownerHouseNumberOrName
            case "ownerName": .ownerName
            case "ownerPostalCode": .ownerPostalCode
            case "ownerState": .ownerState
            case "ownerStreet": .ownerStreet
            case "passport": .passport
            case "passportNumber": .passportNumber
            case "payoutMethod": .payoutMethod
            case "payoutMethodCode": .payoutMethodCode
            case "payoutSchedule": .payoutSchedule
            case "pciSelfAssessment": .pciSelfAssessment
            case "personalData": .personalData
            case "phoneCountryCode": .phoneCountryCode
            case "phoneNumber": .phoneNumber
            case "postalCode": .postalCode
            case "primaryCurrency": .primaryCurrency
            case "reason": .reason
            case "registrationNumber": .registrationNumber
            case "returnUrl": .returnUrl
            case "schedule": .schedule
            case "shareholder": .shareholder
            case "shareholderCode": .shareholderCode
            case "shareholderCodeAndSignatoryCode": .shareholderCodeAndSignatoryCode
            case "shareholderCodeOrSignatoryCode": .shareholderCodeOrSignatoryCode
            case "shareholderType": .shareholderType
            case "shareholderTypes": .shareholderTypes
            case "shopperInteraction": .shopperInteraction
            case "signatory": .signatory
            case "signatoryCode": .signatoryCode
            case "socialSecurityNumber": .socialSecurityNumber
            case "sourceAccountCode": .sourceAccountCode
            case "splitAccount": .splitAccount
            case "splitConfigurationUUID": .splitConfigurationUuid
            case "splitCurrency": .splitCurrency
            case "splitValue": .splitValue
            case "splits": .splits
            case "stateOrProvince": .stateOrProvince
            case "status": .status
            case "stockExchange": .stockExchange
            case "stockNumber": .stockNumber
            case "stockTicker": .stockTicker
            case "store": .store
            case "storeDetail": .storeDetail
            case "storeName": .storeName
            case "storeReference": .storeReference
            case "street": .street
            case "taxId": .taxId
            case "tier": .tier
            case "tierNumber": .tierNumber
            case "transferCode": .transferCode
            case "ultimateParentCompany": .ultimateParentCompany
            case "ultimateParentCompanyAddressDetails": .ultimateParentCompanyAddressDetails
            case "ultimateParentCompanyAddressDetailsCountry": .ultimateParentCompanyAddressDetailsCountry
            case "ultimateParentCompanyBusinessDetails": .ultimateParentCompanyBusinessDetails
            case "ultimateParentCompanyBusinessDetailsLegalBusinessName": .ultimateParentCompanyBusinessDetailsLegalBusinessName
            case "ultimateParentCompanyBusinessDetailsRegistrationNumber": .ultimateParentCompanyBusinessDetailsRegistrationNumber
            case "ultimateParentCompanyCode": .ultimateParentCompanyCode
            case "ultimateParentCompanyStockExchange": .ultimateParentCompanyStockExchange
            case "ultimateParentCompanyStockNumber": .ultimateParentCompanyStockNumber
            case "ultimateParentCompanyStockNumberOrStockTicker": .ultimateParentCompanyStockNumberOrStockTicker
            case "ultimateParentCompanyStockTicker": .ultimateParentCompanyStockTicker
            case "unknown": .unknown
            case "value": .value
            case "verificationType": .verificationType
            case "virtualAccount": .virtualAccount
            case "visaNumber": .visaNumber
            case "webAddress": .webAddress
            case "year": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountCode: "accountCode"
        case .accountHolderCode: "accountHolderCode"
        case .accountHolderDetails: "accountHolderDetails"
        case .accountNumber: "accountNumber"
        case .accountStateType: "accountStateType"
        case .accountStatus: "accountStatus"
        case .accountType: "accountType"
        case .address: "address"
        case .balanceAccount: "balanceAccount"
        case .balanceAccountActive: "balanceAccountActive"
        case .balanceAccountCode: "balanceAccountCode"
        case .balanceAccountId: "balanceAccountId"
        case .bankAccount: "bankAccount"
        case .bankAccountCode: "bankAccountCode"
        case .bankAccountName: "bankAccountName"
        case .bankAccountUuid: "bankAccountUUID"
        case .bankBicSwift: "bankBicSwift"
        case .bankCity: "bankCity"
        case .bankCode: "bankCode"
        case .bankName: "bankName"
        case .bankStatement: "bankStatement"
        case .branchCode: "branchCode"
        case .businessContact: "businessContact"
        case .cardToken: "cardToken"
        case .checkCode: "checkCode"
        case .city: "city"
        case .companyRegistration: "companyRegistration"
        case .constitutionalDocument: "constitutionalDocument"
        case .controller: "controller"
        case .country: "country"
        case .countryCode: "countryCode"
        case .currency: "currency"
        case .currencyCode: "currencyCode"
        case .dateOfBirth: "dateOfBirth"
        case .description: "description"
        case .destinationAccountCode: "destinationAccountCode"
        case .document: "document"
        case .documentContent: "documentContent"
        case .documentExpirationDate: "documentExpirationDate"
        case .documentIssuerCountry: "documentIssuerCountry"
        case .documentIssuerState: "documentIssuerState"
        case .documentName: "documentName"
        case .documentNumber: "documentNumber"
        case .documentType: "documentType"
        case .doingBusinessAs: "doingBusinessAs"
        case .drivingLicence: "drivingLicence"
        case .drivingLicenceBack: "drivingLicenceBack"
        case .drivingLicenceFront: "drivingLicenceFront"
        case .drivingLicense: "drivingLicense"
        case .email: "email"
        case .firstName: "firstName"
        case .formType: "formType"
        case .fullPhoneNumber: "fullPhoneNumber"
        case .gender: "gender"
        case .hopWebserviceUser: "hopWebserviceUser"
        case .houseNumberOrName: "houseNumberOrName"
        case .iban: "iban"
        case .idCard: "idCard"
        case .idCardBack: "idCardBack"
        case .idCardFront: "idCardFront"
        case .idNumber: "idNumber"
        case .identityDocument: "identityDocument"
        case .individualDetails: "individualDetails"
        case .infix: "infix"
        case .jobTitle: "jobTitle"
        case .lastName: "lastName"
        case .lastReviewDate: "lastReviewDate"
        case .legalArrangement: "legalArrangement"
        case .legalArrangementCode: "legalArrangementCode"
        case .legalArrangementEntity: "legalArrangementEntity"
        case .legalArrangementEntityCode: "legalArrangementEntityCode"
        case .legalArrangementLegalForm: "legalArrangementLegalForm"
        case .legalArrangementMember: "legalArrangementMember"
        case .legalArrangementMembers: "legalArrangementMembers"
        case .legalArrangementName: "legalArrangementName"
        case .legalArrangementReference: "legalArrangementReference"
        case .legalArrangementRegistrationNumber: "legalArrangementRegistrationNumber"
        case .legalArrangementTaxNumber: "legalArrangementTaxNumber"
        case .legalArrangementType: "legalArrangementType"
        case .legalBusinessName: "legalBusinessName"
        case .legalEntity: "legalEntity"
        case .legalEntityType: "legalEntityType"
        case .linkedViasVirtualAccount: "linkedViasVirtualAccount"
        case .logo: "logo"
        case .merchantAccount: "merchantAccount"
        case .merchantCategoryCode: "merchantCategoryCode"
        case .merchantHouseNumber: "merchantHouseNumber"
        case .merchantReference: "merchantReference"
        case .microDeposit: "microDeposit"
        case .name: "name"
        case .nationality: "nationality"
        case .originalReference: "originalReference"
        case .ownerCity: "ownerCity"
        case .ownerCountryCode: "ownerCountryCode"
        case .ownerDateOfBirth: "ownerDateOfBirth"
        case .ownerHouseNumberOrName: "ownerHouseNumberOrName"
        case .ownerName: "ownerName"
        case .ownerPostalCode: "ownerPostalCode"
        case .ownerState: "ownerState"
        case .ownerStreet: "ownerStreet"
        case .passport: "passport"
        case .passportNumber: "passportNumber"
        case .payoutMethod: "payoutMethod"
        case .payoutMethodCode: "payoutMethodCode"
        case .payoutSchedule: "payoutSchedule"
        case .pciSelfAssessment: "pciSelfAssessment"
        case .personalData: "personalData"
        case .phoneCountryCode: "phoneCountryCode"
        case .phoneNumber: "phoneNumber"
        case .postalCode: "postalCode"
        case .primaryCurrency: "primaryCurrency"
        case .reason: "reason"
        case .registrationNumber: "registrationNumber"
        case .returnUrl: "returnUrl"
        case .schedule: "schedule"
        case .shareholder: "shareholder"
        case .shareholderCode: "shareholderCode"
        case .shareholderCodeAndSignatoryCode: "shareholderCodeAndSignatoryCode"
        case .shareholderCodeOrSignatoryCode: "shareholderCodeOrSignatoryCode"
        case .shareholderType: "shareholderType"
        case .shareholderTypes: "shareholderTypes"
        case .shopperInteraction: "shopperInteraction"
        case .signatory: "signatory"
        case .signatoryCode: "signatoryCode"
        case .socialSecurityNumber: "socialSecurityNumber"
        case .sourceAccountCode: "sourceAccountCode"
        case .splitAccount: "splitAccount"
        case .splitConfigurationUuid: "splitConfigurationUUID"
        case .splitCurrency: "splitCurrency"
        case .splitValue: "splitValue"
        case .splits: "splits"
        case .stateOrProvince: "stateOrProvince"
        case .status: "status"
        case .stockExchange: "stockExchange"
        case .stockNumber: "stockNumber"
        case .stockTicker: "stockTicker"
        case .store: "store"
        case .storeDetail: "storeDetail"
        case .storeName: "storeName"
        case .storeReference: "storeReference"
        case .street: "street"
        case .taxId: "taxId"
        case .tier: "tier"
        case .tierNumber: "tierNumber"
        case .transferCode: "transferCode"
        case .ultimateParentCompany: "ultimateParentCompany"
        case .ultimateParentCompanyAddressDetails: "ultimateParentCompanyAddressDetails"
        case .ultimateParentCompanyAddressDetailsCountry: "ultimateParentCompanyAddressDetailsCountry"
        case .ultimateParentCompanyBusinessDetails: "ultimateParentCompanyBusinessDetails"
        case .ultimateParentCompanyBusinessDetailsLegalBusinessName: "ultimateParentCompanyBusinessDetailsLegalBusinessName"
        case .ultimateParentCompanyBusinessDetailsRegistrationNumber: "ultimateParentCompanyBusinessDetailsRegistrationNumber"
        case .ultimateParentCompanyCode: "ultimateParentCompanyCode"
        case .ultimateParentCompanyStockExchange: "ultimateParentCompanyStockExchange"
        case .ultimateParentCompanyStockNumber: "ultimateParentCompanyStockNumber"
        case .ultimateParentCompanyStockNumberOrStockTicker: "ultimateParentCompanyStockNumberOrStockTicker"
        case .ultimateParentCompanyStockTicker: "ultimateParentCompanyStockTicker"
        case .unknown: "unknown"
        case .value: "value"
        case .verificationType: "verificationType"
        case .virtualAccount: "virtualAccount"
        case .visaNumber: "visaNumber"
        case .webAddress: "webAddress"
        case .year: "year"
        case .other(let value): value
        }
    }
}

extension Adyen.Platforms.Notification.FieldType {
    public enum FieldName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountCode
        case accountHolderCode
        case accountHolderDetails
        case accountNumber
        case accountStateType
        case accountStatus
        case accountType
        case address
        case balanceAccount
        case balanceAccountActive
        case balanceAccountCode
        case balanceAccountId
        case bankAccount
        case bankAccountCode
        case bankAccountName
        case bankAccountUuid
        case bankBicSwift
        case bankCity
        case bankCode
        case bankName
        case bankStatement
        case branchCode
        case businessContact
        case cardToken
        case checkCode
        case city
        case companyRegistration
        case constitutionalDocument
        case controller
        case country
        case countryCode
        case currency
        case currencyCode
        case dateOfBirth
        case description
        case destinationAccountCode
        case document
        case documentContent
        case documentExpirationDate
        case documentIssuerCountry
        case documentIssuerState
        case documentName
        case documentNumber
        case documentType
        case doingBusinessAs
        case drivingLicence
        case drivingLicenceBack
        case drivingLicenceFront
        case drivingLicense
        case email
        case firstName
        case formType
        case fullPhoneNumber
        case gender
        case hopWebserviceUser
        case houseNumberOrName
        case iban
        case idCard
        case idCardBack
        case idCardFront
        case idNumber
        case identityDocument
        case individualDetails
        case infix
        case jobTitle
        case lastName
        case lastReviewDate
        case legalArrangement
        case legalArrangementCode
        case legalArrangementEntity
        case legalArrangementEntityCode
        case legalArrangementLegalForm
        case legalArrangementMember
        case legalArrangementMembers
        case legalArrangementName
        case legalArrangementReference
        case legalArrangementRegistrationNumber
        case legalArrangementTaxNumber
        case legalArrangementType
        case legalBusinessName
        case legalEntity
        case legalEntityType
        case linkedViasVirtualAccount
        case logo
        case merchantAccount
        case merchantCategoryCode
        case merchantHouseNumber
        case merchantReference
        case microDeposit
        case name
        case nationality
        case originalReference
        case ownerCity
        case ownerCountryCode
        case ownerDateOfBirth
        case ownerHouseNumberOrName
        case ownerName
        case ownerPostalCode
        case ownerState
        case ownerStreet
        case passport
        case passportNumber
        case payoutMethod
        case payoutMethodCode
        case payoutSchedule
        case pciSelfAssessment
        case personalData
        case phoneCountryCode
        case phoneNumber
        case postalCode
        case primaryCurrency
        case reason
        case registrationNumber
        case returnUrl
        case schedule
        case shareholder
        case shareholderCode
        case shareholderCodeAndSignatoryCode
        case shareholderCodeOrSignatoryCode
        case shareholderType
        case shareholderTypes
        case shopperInteraction
        case signatory
        case signatoryCode
        case socialSecurityNumber
        case sourceAccountCode
        case splitAccount
        case splitConfigurationUuid
        case splitCurrency
        case splitValue
        case splits
        case stateOrProvince
        case status
        case stockExchange
        case stockNumber
        case stockTicker
        case store
        case storeDetail
        case storeName
        case storeReference
        case street
        case taxId
        case tier
        case tierNumber
        case transferCode
        case ultimateParentCompany
        case ultimateParentCompanyAddressDetails
        case ultimateParentCompanyAddressDetailsCountry
        case ultimateParentCompanyBusinessDetails
        case ultimateParentCompanyBusinessDetailsLegalBusinessName
        case ultimateParentCompanyBusinessDetailsRegistrationNumber
        case ultimateParentCompanyCode
        case ultimateParentCompanyStockExchange
        case ultimateParentCompanyStockNumber
        case ultimateParentCompanyStockNumberOrStockTicker
        case ultimateParentCompanyStockTicker
        case unknown
        case value
        case verificationType
        case virtualAccount
        case visaNumber
        case webAddress
        case year
        case other(String)
    }
}
