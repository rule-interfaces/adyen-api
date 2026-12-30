import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("configurationProfileId")
        public var configurationProfileId: String
        public var activation: String?
        @Named("activationUrl")
        public var activationUrl: String?
        @Named("bulkAddress")
        public var bulkAddress: Adyen.Webhooks.Relayed.Authorisation.BulkAddress?
        @Named("cardImageId")
        public var cardImageId: String?
        public var carrier: String?
        @Named("carrierImageId")
        public var carrierImageId: String?
        public var currency: String?
        public var envelope: String?
        public var insert: String?
        public var languages: [String]?
        @Named("logoImageId")
        public var logoImageId: String?
        @Named("pinMailer")
        public var pinMailer: String?
        @Named("printLine")
        public var printLine: String?
        @Named("shipmentMethod")
        public var shipmentMethod: String?

        public init(
            configurationProfileId: String,
            activation: String? = nil,
            activationUrl: String? = nil,
            bulkAddress: Adyen.Webhooks.Relayed.Authorisation.BulkAddress? = nil,
            cardImageId: String? = nil,
            carrier: String? = nil,
            carrierImageId: String? = nil,
            currency: String? = nil,
            envelope: String? = nil,
            insert: String? = nil,
            languages: [String]? = nil,
            logoImageId: String? = nil,
            pinMailer: String? = nil,
            printLine: String? = nil,
            shipmentMethod: String? = nil
        ) {
            self.configurationProfileId = configurationProfileId
            self.activation = activation
            self.activationUrl = activationUrl
            self.bulkAddress = bulkAddress
            self.cardImageId = cardImageId
            self.carrier = carrier
            self.carrierImageId = carrierImageId
            self.currency = currency
            self.envelope = envelope
            self.insert = insert
            self.languages = languages
            self.logoImageId = logoImageId
            self.pinMailer = pinMailer
            self.printLine = printLine
            self.shipmentMethod = shipmentMethod
        }
    }
}
