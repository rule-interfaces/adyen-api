public import Adyen_Payments_App_Types

extension Adyen.Payments.App.Path {
    public struct Merchants: Sendable {
        package let contract: AdyenPaymentsAppContracts.API
    }
}

extension Adyen.Payments.App.Path {
    public var merchants: Adyen.Payments.App.Path.Merchants { .init(contract: contract) }
}
