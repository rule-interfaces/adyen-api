public import Adyen_Bin_Lookup_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenBinLookupContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Get3dsAvailability: Get3dsAvailability.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenBinLookupContracts.API.Get3dsAvailability.RequestValues.CallAsFunction
            ) async throws(Adyen.Bin.Lookup.Failure) -> Adyen.Bin.Lookup.ThreeDSAvailabilityResponse
        }
    }
}

extension AdyenBinLookupContracts.API.Get3dsAvailability: HTTP.Interface {}

extension AdyenBinLookupContracts.API.Get3dsAvailability.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/BinLookup/v54/get3dsAvailability"
        HTTP.Body.json(AdyenBinLookupContracts.API.Get3dsAvailability.RequestValues.CallAsFunction.self)
    }
}

extension AdyenBinLookupContracts.API.Get3dsAvailability {
    public enum RequestValues {}
}

extension AdyenBinLookupContracts.API.Get3dsAvailability.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("additionalData")
        public var additionalData: [String: String]?
        public var brands: [String]?
        @Named("cardNumber")
        public var cardNumber: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("shopperReference")
        public var shopperReference: String?

        public init(
            merchantAccount: String,
            additionalData: [String: String]? = nil,
            brands: [String]? = nil,
            cardNumber: String? = nil,
            recurringDetailReference: String? = nil,
            shopperReference: String? = nil
        ) {
            self.merchantAccount = merchantAccount
            self.additionalData = additionalData
            self.brands = brands
            self.cardNumber = cardNumber
            self.recurringDetailReference = recurringDetailReference
            self.shopperReference = shopperReference
        }
    }
}

extension AdyenBinLookupContracts.API.Get3dsAvailability.RequestValues.CallAsFunction: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "merchantAccount": merchantAccount as Any,
                "additionalData": additionalData as Any,
                "brands": brands as Any,
                "cardNumber": cardNumber.map { _ in "hidden" } as Any,
                "recurringDetailReference": recurringDetailReference as Any,
                "shopperReference": shopperReference as Any,
            ],
            displayStyle: .struct
        )
    }
}
