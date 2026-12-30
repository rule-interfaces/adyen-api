import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutVoucherAction: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Checkout.CheckoutVoucherAction.TypeValue
        @Named("alternativeReference")
        public var alternativeReference: String?
        @Named("collectionInstitutionNumber")
        public var collectionInstitutionNumber: String?
        @Named("downloadUrl")
        public var downloadUrl: String?
        public var entity: String?
        @Named("expiresAt")
        public var expiresAt: String?
        @Named("initialAmount")
        public var initialAmount: Adyen.Checkout.Amount?
        @Named("instructionsUrl")
        public var instructionsUrl: String?
        public var issuer: String?
        @Named("maskedTelephoneNumber")
        public var maskedTelephoneNumber: String?
        @Named("merchantName")
        public var merchantName: String?
        @Named("merchantReference")
        public var merchantReference: String?
        @Named("passCreationToken")
        public var passCreationToken: String?
        @Named("paymentData")
        public var paymentData: String?
        @Named("paymentMethodType")
        public var paymentMethodType: String?
        public var reference: String?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperName")
        public var shopperName: String?
        public var surcharge: Adyen.Checkout.Amount?
        @Named("totalAmount")
        public var totalAmount: Adyen.Checkout.Amount?
        public var url: String?

        public init(
            alternativeReference: String? = nil,
            collectionInstitutionNumber: String? = nil,
            downloadUrl: String? = nil,
            entity: String? = nil,
            expiresAt: String? = nil,
            initialAmount: Adyen.Checkout.Amount? = nil,
            instructionsUrl: String? = nil,
            issuer: String? = nil,
            maskedTelephoneNumber: String? = nil,
            merchantName: String? = nil,
            merchantReference: String? = nil,
            passCreationToken: String? = nil,
            paymentData: String? = nil,
            paymentMethodType: String? = nil,
            reference: String? = nil,
            shopperEmail: String? = nil,
            shopperName: String? = nil,
            surcharge: Adyen.Checkout.Amount? = nil,
            totalAmount: Adyen.Checkout.Amount? = nil,
            url: String? = nil
        ) {
            self.alternativeReference = alternativeReference
            self.collectionInstitutionNumber = collectionInstitutionNumber
            self.downloadUrl = downloadUrl
            self.entity = entity
            self.expiresAt = expiresAt
            self.initialAmount = initialAmount
            self.instructionsUrl = instructionsUrl
            self.issuer = issuer
            self.maskedTelephoneNumber = maskedTelephoneNumber
            self.merchantName = merchantName
            self.merchantReference = merchantReference
            self.passCreationToken = passCreationToken
            self.paymentData = paymentData
            self.paymentMethodType = paymentMethodType
            self.reference = reference
            self.shopperEmail = shopperEmail
            self.shopperName = shopperName
            self.surcharge = surcharge
            self.totalAmount = totalAmount
            self.url = url
            self.type = .voucher
        }

        private init(
            type: Adyen.Checkout.CheckoutVoucherAction.TypeValue,
            alternativeReference: String?,
            collectionInstitutionNumber: String?,
            downloadUrl: String?,
            entity: String?,
            expiresAt: String?,
            initialAmount: Adyen.Checkout.Amount?,
            instructionsUrl: String?,
            issuer: String?,
            maskedTelephoneNumber: String?,
            merchantName: String?,
            merchantReference: String?,
            passCreationToken: String?,
            paymentData: String?,
            paymentMethodType: String?,
            reference: String?,
            shopperEmail: String?,
            shopperName: String?,
            surcharge: Adyen.Checkout.Amount?,
            totalAmount: Adyen.Checkout.Amount?,
            url: String?
        ) {
            self.type = type
            self.alternativeReference = alternativeReference
            self.collectionInstitutionNumber = collectionInstitutionNumber
            self.downloadUrl = downloadUrl
            self.entity = entity
            self.expiresAt = expiresAt
            self.initialAmount = initialAmount
            self.instructionsUrl = instructionsUrl
            self.issuer = issuer
            self.maskedTelephoneNumber = maskedTelephoneNumber
            self.merchantName = merchantName
            self.merchantReference = merchantReference
            self.passCreationToken = passCreationToken
            self.paymentData = paymentData
            self.paymentMethodType = paymentMethodType
            self.reference = reference
            self.shopperEmail = shopperEmail
            self.shopperName = shopperName
            self.surcharge = surcharge
            self.totalAmount = totalAmount
            self.url = url
        }
    }
}

extension Adyen.Checkout.CheckoutVoucherAction.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.CheckoutVoucherAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case voucher
    }
}

extension Adyen.Checkout.CheckoutVoucherAction: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "alternativeReference": alternativeReference as Any,
                "collectionInstitutionNumber": collectionInstitutionNumber as Any,
                "downloadUrl": downloadUrl as Any,
                "entity": entity as Any,
                "expiresAt": expiresAt as Any,
                "initialAmount": initialAmount as Any,
                "instructionsUrl": instructionsUrl as Any,
                "issuer": issuer as Any,
                "maskedTelephoneNumber": maskedTelephoneNumber as Any,
                "merchantName": merchantName as Any,
                "merchantReference": merchantReference as Any,
                "passCreationToken": passCreationToken.map { _ in "hidden" } as Any,
                "paymentData": paymentData as Any,
                "paymentMethodType": paymentMethodType as Any,
                "reference": reference as Any,
                "shopperEmail": shopperEmail as Any,
                "shopperName": shopperName as Any,
                "surcharge": surcharge as Any,
                "totalAmount": totalAmount as Any,
                "url": url as Any,
            ],
            displayStyle: .struct
        )
    }
}
