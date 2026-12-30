import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant.PaymentMethodSetting {
    public struct GetApplePayDomains: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let paymentMethodId: String
    }
}

extension Adyen.Management.Path.Merchant.PaymentMethodSetting {
    public var getApplePayDomains: Adyen.Management.Path.Merchant.PaymentMethodSetting.GetApplePayDomains { .init(contract: contract, merchantId: merchantId, paymentMethodId: paymentMethodId) }
}

extension Adyen.Management.Path.Merchant.PaymentMethodSetting.GetApplePayDomains {
    public func callAsFunction() async throws(Adyen.Management.Failure) -> Adyen.Management.ApplePayResponseInfo {
        try await self.contract.merchants.paymentMethodSettings.getApplePayDomains(merchantId: self.merchantId, paymentMethodId: self.paymentMethodId)
    }
}
