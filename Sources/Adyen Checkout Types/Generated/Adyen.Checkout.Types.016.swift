import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardDonations: Hashable, Sendable, JSON.Coded {
        @Named("billingSequenceNumber")
        public var billingSequenceNumber: String?
        public var brand: String?
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("cupsecureplus.smscode")
        public var cupsecureplusSmscode: String?
        public var cvc: String?
        @Named("encryptedCard")
        public var encryptedCard: String?
        @Named("encryptedCardNumber")
        public var encryptedCardNumber: String?
        @Named("encryptedExpiryMonth")
        public var encryptedExpiryMonth: String?
        @Named("encryptedExpiryYear")
        public var encryptedExpiryYear: String?
        @Named("encryptedPassword")
        public var encryptedPassword: String?
        @Named("encryptedSecurityCode")
        public var encryptedSecurityCode: String?
        @Named("expiryMonth")
        public var expiryMonth: String?
        @Named("expiryYear")
        public var expiryYear: String?
        @Named("fastlaneData")
        public var fastlaneData: String?
        @Named("fundingSource")
        public var fundingSource: Adyen.Checkout.CardDonations.FundingSource?
        @Named("holderName")
        public var holderName: String?
        @Named("networkPaymentReference")
        public var networkPaymentReference: String?
        public var number: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("shopperNotificationReference")
        public var shopperNotificationReference: String?
        @Named("srcCorrelationId")
        public var srcCorrelationId: String?
        @Named("srcDigitalCardId")
        public var srcDigitalCardId: String?
        @Named("srcScheme")
        public var srcScheme: String?
        @Named("srcTokenReference")
        public var srcTokenReference: String?
        @Named("storeClickToPayProfile")
        public var storeClickToPayProfile: Bool?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        @Named("threeDS2SdkVersion")
        public var threeDs2SdkVersion: String?
        public var type: Adyen.Checkout.CardDonations.TypeValue?

        public init(
            billingSequenceNumber: String? = nil,
            brand: String? = nil,
            checkoutAttemptId: String? = nil,
            cupsecureplusSmscode: String? = nil,
            cvc: String? = nil,
            encryptedCard: String? = nil,
            encryptedCardNumber: String? = nil,
            encryptedExpiryMonth: String? = nil,
            encryptedExpiryYear: String? = nil,
            encryptedPassword: String? = nil,
            encryptedSecurityCode: String? = nil,
            expiryMonth: String? = nil,
            expiryYear: String? = nil,
            fastlaneData: String? = nil,
            fundingSource: Adyen.Checkout.CardDonations.FundingSource? = nil,
            holderName: String? = nil,
            networkPaymentReference: String? = nil,
            number: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            shopperNotificationReference: String? = nil,
            srcCorrelationId: String? = nil,
            srcDigitalCardId: String? = nil,
            srcScheme: String? = nil,
            srcTokenReference: String? = nil,
            storeClickToPayProfile: Bool? = nil,
            storedPaymentMethodId: String? = nil,
            threeDs2SdkVersion: String? = nil,
            type: Adyen.Checkout.CardDonations.TypeValue? = nil
        ) {
            self.billingSequenceNumber = billingSequenceNumber
            self.brand = brand
            self.checkoutAttemptId = checkoutAttemptId
            self.cupsecureplusSmscode = cupsecureplusSmscode
            self.cvc = cvc
            self.encryptedCard = encryptedCard
            self.encryptedCardNumber = encryptedCardNumber
            self.encryptedExpiryMonth = encryptedExpiryMonth
            self.encryptedExpiryYear = encryptedExpiryYear
            self.encryptedPassword = encryptedPassword
            self.encryptedSecurityCode = encryptedSecurityCode
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.fastlaneData = fastlaneData
            self.fundingSource = fundingSource
            self.holderName = holderName
            self.networkPaymentReference = networkPaymentReference
            self.number = number
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.shopperNotificationReference = shopperNotificationReference
            self.srcCorrelationId = srcCorrelationId
            self.srcDigitalCardId = srcDigitalCardId
            self.srcScheme = srcScheme
            self.srcTokenReference = srcTokenReference
            self.storeClickToPayProfile = storeClickToPayProfile
            self.storedPaymentMethodId = storedPaymentMethodId
            self.threeDs2SdkVersion = threeDs2SdkVersion
            self.type = type
        }
    }
}

extension Adyen.Checkout.CardDonations.FundingSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit": .credit
            case "debit": .debit
            case "prepaid": .prepaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "credit"
        case .debit: "debit"
        case .prepaid: "prepaid"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.CardDonations.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bcmc": .bcmc
            case "scheme": .scheme
            case "networkToken": .networkToken
            case "giftcard": .giftcard
            case "card": .card
            case "clicktopay": .clicktopay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bcmc: "bcmc"
        case .scheme: "scheme"
        case .networkToken: "networkToken"
        case .giftcard: "giftcard"
        case .card: "card"
        case .clicktopay: "clicktopay"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.CardDonations {
    public enum FundingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case other(String)
    }
}

extension Adyen.Checkout.CardDonations {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bcmc
        case scheme
        case networkToken
        case giftcard
        case card
        case clicktopay
        case other(String)
    }
}

extension Adyen.Checkout.CardDonations: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "billingSequenceNumber": billingSequenceNumber as Any,
                "brand": brand as Any,
                "checkoutAttemptId": checkoutAttemptId as Any,
                "cupsecureplusSmscode": cupsecureplusSmscode.map { _ in "hidden" } as Any,
                "cvc": cvc.map { _ in "hidden" } as Any,
                "encryptedCard": encryptedCard.map { _ in "hidden" } as Any,
                "encryptedCardNumber": encryptedCardNumber.map { _ in "hidden" } as Any,
                "encryptedExpiryMonth": encryptedExpiryMonth.map { _ in "hidden" } as Any,
                "encryptedExpiryYear": encryptedExpiryYear.map { _ in "hidden" } as Any,
                "encryptedPassword": encryptedPassword.map { _ in "hidden" } as Any,
                "encryptedSecurityCode": encryptedSecurityCode.map { _ in "hidden" } as Any,
                "expiryMonth": expiryMonth as Any,
                "expiryYear": expiryYear as Any,
                "fastlaneData": fastlaneData as Any,
                "fundingSource": fundingSource as Any,
                "holderName": holderName as Any,
                "networkPaymentReference": networkPaymentReference as Any,
                "number": number.map { _ in "hidden" } as Any,
                "recurringDetailReference": recurringDetailReference as Any,
                "sdkData": sdkData as Any,
                "shopperNotificationReference": shopperNotificationReference as Any,
                "srcCorrelationId": srcCorrelationId as Any,
                "srcDigitalCardId": srcDigitalCardId as Any,
                "srcScheme": srcScheme as Any,
                "srcTokenReference": srcTokenReference as Any,
                "storeClickToPayProfile": storeClickToPayProfile as Any,
                "storedPaymentMethodId": storedPaymentMethodId as Any,
                "threeDs2SdkVersion": threeDs2SdkVersion as Any,
                "type": type as Any,
            ],
            displayStyle: .struct
        )
    }
}
