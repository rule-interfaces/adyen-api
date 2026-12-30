public import Adyen_Payments_App_Types

extension Adyen.Payments.App.Path.Merchant {
    public struct Stores: Sendable {
        package let contract: AdyenPaymentsAppContracts.API
        package let merchantId: String
    }
}

extension Adyen.Payments.App.Path.Merchant {
    public var stores: Adyen.Payments.App.Path.Merchant.Stores { .init(contract: contract, merchantId: merchantId) }
}
