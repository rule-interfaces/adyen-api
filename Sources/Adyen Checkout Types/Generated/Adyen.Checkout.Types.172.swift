import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredPaymentMethod: Hashable, Sendable, JSON.Coded {
        @Named("bankAccountNumber")
        public var bankAccountNumber: String?
        @Named("bankLocationId")
        public var bankLocationId: String?
        public var brand: String?
        public var cashtag: String?
        @Named("expiryMonth")
        public var expiryMonth: String?
        @Named("expiryYear")
        public var expiryYear: String?
        @Named("externalToken")
        public var externalToken: String?
        @Named("holderName")
        public var holderName: String?
        public var iban: String?
        public var id: String?
        public var label: String?
        @Named("lastFour")
        public var lastFour: String?
        public var name: String?
        @Named("networkTxReference")
        public var networkTxReference: String?
        @Named("ownerName")
        public var ownerName: String?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("supportedRecurringProcessingModels")
        public var supportedRecurringProcessingModels: [String]?
        @Named("supportedShopperInteractions")
        public var supportedShopperInteractions: [String]?
        @Named("transactionLinkId")
        public var transactionLinkId: String?
        public var type: String?

        public init(
            bankAccountNumber: String? = nil,
            bankLocationId: String? = nil,
            brand: String? = nil,
            cashtag: String? = nil,
            expiryMonth: String? = nil,
            expiryYear: String? = nil,
            externalToken: String? = nil,
            holderName: String? = nil,
            iban: String? = nil,
            id: String? = nil,
            label: String? = nil,
            lastFour: String? = nil,
            name: String? = nil,
            networkTxReference: String? = nil,
            ownerName: String? = nil,
            shopperEmail: String? = nil,
            supportedRecurringProcessingModels: [String]? = nil,
            supportedShopperInteractions: [String]? = nil,
            transactionLinkId: String? = nil,
            type: String? = nil
        ) {
            self.bankAccountNumber = bankAccountNumber
            self.bankLocationId = bankLocationId
            self.brand = brand
            self.cashtag = cashtag
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.externalToken = externalToken
            self.holderName = holderName
            self.iban = iban
            self.id = id
            self.label = label
            self.lastFour = lastFour
            self.name = name
            self.networkTxReference = networkTxReference
            self.ownerName = ownerName
            self.shopperEmail = shopperEmail
            self.supportedRecurringProcessingModels = supportedRecurringProcessingModels
            self.supportedShopperInteractions = supportedShopperInteractions
            self.transactionLinkId = transactionLinkId
            self.type = type
        }
    }
}

extension Adyen.Checkout.StoredPaymentMethod: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "bankAccountNumber": bankAccountNumber as Any,
                "bankLocationId": bankLocationId as Any,
                "brand": brand as Any,
                "cashtag": cashtag as Any,
                "expiryMonth": expiryMonth as Any,
                "expiryYear": expiryYear as Any,
                "externalToken": externalToken.map { _ in "hidden" } as Any,
                "holderName": holderName as Any,
                "iban": iban as Any,
                "id": id as Any,
                "label": label as Any,
                "lastFour": lastFour as Any,
                "name": name as Any,
                "networkTxReference": networkTxReference as Any,
                "ownerName": ownerName as Any,
                "shopperEmail": shopperEmail as Any,
                "supportedRecurringProcessingModels": supportedRecurringProcessingModels as Any,
                "supportedShopperInteractions": supportedShopperInteractions as Any,
                "transactionLinkId": transactionLinkId as Any,
                "type": type as Any,
            ],
            displayStyle: .struct
        )
    }
}
