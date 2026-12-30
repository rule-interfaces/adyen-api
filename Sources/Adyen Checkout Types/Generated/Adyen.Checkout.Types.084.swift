import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KlarnaNetworkDetails: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Checkout.KlarnaNetworkDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("klarnaNetworkData")
        public var klarnaNetworkData: String?
        @Named("klarnaNetworkPaymentAccountId")
        public var klarnaNetworkPaymentAccountId: String?
        @Named("klarnaNetworkSessionToken")
        public var klarnaNetworkSessionToken: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        public var subtype: Adyen.Checkout.KlarnaNetworkDetails.Subtype?

        public init(
            checkoutAttemptId: String? = nil,
            klarnaNetworkData: String? = nil,
            klarnaNetworkPaymentAccountId: String? = nil,
            klarnaNetworkSessionToken: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            subtype: Adyen.Checkout.KlarnaNetworkDetails.Subtype? = nil
        ) {
            self.checkoutAttemptId = checkoutAttemptId
            self.klarnaNetworkData = klarnaNetworkData
            self.klarnaNetworkPaymentAccountId = klarnaNetworkPaymentAccountId
            self.klarnaNetworkSessionToken = klarnaNetworkSessionToken
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.subtype = subtype
            self.type = .klarnaNetwork
        }

        private init(
            type: Adyen.Checkout.KlarnaNetworkDetails.TypeValue,
            checkoutAttemptId: String?,
            klarnaNetworkData: String?,
            klarnaNetworkPaymentAccountId: String?,
            klarnaNetworkSessionToken: String?,
            recurringDetailReference: String?,
            sdkData: String?,
            storedPaymentMethodId: String?,
            subtype: Adyen.Checkout.KlarnaNetworkDetails.Subtype?
        ) {
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.klarnaNetworkData = klarnaNetworkData
            self.klarnaNetworkPaymentAccountId = klarnaNetworkPaymentAccountId
            self.klarnaNetworkSessionToken = klarnaNetworkSessionToken
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.subtype = subtype
        }
    }
}

extension Adyen.Checkout.KlarnaNetworkDetails.Subtype {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "redirect": .redirect
            case "sdk": .sdk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .redirect: "redirect"
        case .sdk: "sdk"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.KlarnaNetworkDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.KlarnaNetworkDetails {
    public enum Subtype: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redirect
        case sdk
        case other(String)
    }
}

extension Adyen.Checkout.KlarnaNetworkDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case klarnaNetwork = "klarna_network"
    }
}

extension Adyen.Checkout.KlarnaNetworkDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "checkoutAttemptId": checkoutAttemptId as Any,
                "klarnaNetworkData": klarnaNetworkData as Any,
                "klarnaNetworkPaymentAccountId": klarnaNetworkPaymentAccountId as Any,
                "klarnaNetworkSessionToken": klarnaNetworkSessionToken.map { _ in "hidden" } as Any,
                "recurringDetailReference": recurringDetailReference as Any,
                "sdkData": sdkData as Any,
                "storedPaymentMethodId": storedPaymentMethodId as Any,
                "subtype": subtype as Any,
            ],
            displayStyle: .struct
        )
    }
}
