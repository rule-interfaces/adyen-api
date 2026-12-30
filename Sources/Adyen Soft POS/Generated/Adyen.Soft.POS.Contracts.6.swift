public import Adyen_Soft_POS_Types

extension Adyen.Soft.POS.Path.Auth {
    public struct Certificate: Sendable {
        package let contract: AdyenSoftPOSContracts.API
    }
}

extension Adyen.Soft.POS.Path.Auth {
    public var certificate: Adyen.Soft.POS.Path.Auth.Certificate { .init(contract: contract) }
}

extension Adyen.Soft.POS.Path.Auth.Certificate {
    public func create(
        merchantAccount: String,
        setupToken: String,
        store: String? = nil,
        subMerchantData: Adyen.Soft.POS.SubMerchantData? = nil
    ) async throws(Adyen.Soft.POS.Failure) -> Adyen.Soft.POS.CertificateLoadingResponse {
        try await self.contract.auth.certificate.create(
            AdyenSoftPOSContracts.API.Auth.Certificate.Request.Create(merchantAccount: merchantAccount, setupToken: setupToken, store: store, subMerchantData: subMerchantData)
        )
    }
}
