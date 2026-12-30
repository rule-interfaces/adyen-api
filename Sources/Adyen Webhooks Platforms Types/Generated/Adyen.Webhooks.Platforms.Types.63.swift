import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreDetail: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Webhooks.Platforms.ViasAddress
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("merchantCategoryCode")
        public var merchantCategoryCode: String
        @Named("fullPhoneNumber")
        public var fullPhoneNumber: String?
        public var logo: String?
        @Named("merchantHouseNumber")
        public var merchantHouseNumber: String?
        @Named("phoneNumber")
        public var phoneNumber: Adyen.Webhooks.Platforms.ViasPhoneNumber?
        @Named("shopperInteraction")
        public var shopperInteraction: Adyen.Webhooks.Platforms.StoreDetail.ShopperInteraction?
        @Named("splitConfigurationUUID")
        public var splitConfigurationUuid: String?
        public var status: Adyen.Webhooks.Platforms.StoreDetail.Status?
        public var store: String?
        @Named("storeName")
        public var storeName: String?
        @Named("storeReference")
        public var storeReference: String?
        @Named("virtualAccount")
        public var virtualAccount: String?
        @Named("webAddress")
        public var webAddress: String?

        public init(
            address: Adyen.Webhooks.Platforms.ViasAddress,
            merchantAccount: String,
            merchantCategoryCode: String,
            fullPhoneNumber: String? = nil,
            logo: String? = nil,
            merchantHouseNumber: String? = nil,
            phoneNumber: Adyen.Webhooks.Platforms.ViasPhoneNumber? = nil,
            shopperInteraction: Adyen.Webhooks.Platforms.StoreDetail.ShopperInteraction? = nil,
            splitConfigurationUuid: String? = nil,
            status: Adyen.Webhooks.Platforms.StoreDetail.Status? = nil,
            store: String? = nil,
            storeName: String? = nil,
            storeReference: String? = nil,
            virtualAccount: String? = nil,
            webAddress: String? = nil
        ) {
            self.address = address
            self.merchantAccount = merchantAccount
            self.merchantCategoryCode = merchantCategoryCode
            self.fullPhoneNumber = fullPhoneNumber
            self.logo = logo
            self.merchantHouseNumber = merchantHouseNumber
            self.phoneNumber = phoneNumber
            self.shopperInteraction = shopperInteraction
            self.splitConfigurationUuid = splitConfigurationUuid
            self.status = status
            self.store = store
            self.storeName = storeName
            self.storeReference = storeReference
            self.virtualAccount = virtualAccount
            self.webAddress = webAddress
        }
    }
}

extension Adyen.Webhooks.Platforms.StoreDetail.ShopperInteraction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Ecommerce": .ecommerce
            case "POS": .pos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ecommerce: "Ecommerce"
        case .pos: "POS"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.StoreDetail.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Closed": .closed
            case "Inactive": .inactive
            case "InactiveWithModifications": .inactiveWithModifications
            case "Pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .closed: "Closed"
        case .inactive: "Inactive"
        case .inactiveWithModifications: "InactiveWithModifications"
        case .pending: "Pending"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.StoreDetail {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case pos
        case other(String)
    }
}

extension Adyen.Webhooks.Platforms.StoreDetail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case inactiveWithModifications
        case pending
        case other(String)
    }
}
