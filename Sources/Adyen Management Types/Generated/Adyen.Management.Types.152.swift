import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Store: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Adyen.Management.Links?
        public var address: Adyen.Management.StoreLocation?
        @Named("businessLineIds")
        public var businessLineIds: [String]?
        public var description: String?
        @Named("externalReferenceId")
        public var externalReferenceId: String?
        public var id: String?
        @Named("localizedInformation")
        public var localizedInformation: Adyen.Management.LocalizedInformation?
        @Named("merchantId")
        public var merchantId: String?
        @Named("phoneNumber")
        public var phoneNumber: String?
        public var reference: String?
        @Named("shopperStatement")
        public var shopperStatement: String?
        @Named("splitConfiguration")
        public var splitConfiguration: Adyen.Management.StoreSplitConfiguration?
        public var status: Adyen.Management.Store.Status?
        @Named("subMerchantData")
        public var subMerchantData: Adyen.Management.SubMerchantData?

        public init(
            links: Adyen.Management.Links? = nil,
            address: Adyen.Management.StoreLocation? = nil,
            businessLineIds: [String]? = nil,
            description: String? = nil,
            externalReferenceId: String? = nil,
            id: String? = nil,
            localizedInformation: Adyen.Management.LocalizedInformation? = nil,
            merchantId: String? = nil,
            phoneNumber: String? = nil,
            reference: String? = nil,
            shopperStatement: String? = nil,
            splitConfiguration: Adyen.Management.StoreSplitConfiguration? = nil,
            status: Adyen.Management.Store.Status? = nil,
            subMerchantData: Adyen.Management.SubMerchantData? = nil
        ) {
            self.links = links
            self.address = address
            self.businessLineIds = businessLineIds
            self.description = description
            self.externalReferenceId = externalReferenceId
            self.id = id
            self.localizedInformation = localizedInformation
            self.merchantId = merchantId
            self.phoneNumber = phoneNumber
            self.reference = reference
            self.shopperStatement = shopperStatement
            self.splitConfiguration = splitConfiguration
            self.status = status
            self.subMerchantData = subMerchantData
        }
    }
}

extension Adyen.Management.Store.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "closed": .closed
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .closed: "closed"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.Store {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case other(String)
    }
}
