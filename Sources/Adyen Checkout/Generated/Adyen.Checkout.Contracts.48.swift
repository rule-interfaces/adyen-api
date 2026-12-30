public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct Payment: Sendable {
        package let contract: AdyenCheckoutContracts.API
        package let paymentPspReference: String
    }
}

extension Adyen.Checkout.Path {
    public func payment(_ paymentPspReference: String) -> Adyen.Checkout.Path.Payment { .init(contract: contract, paymentPspReference: paymentPspReference) }
}

extension Adyen.Checkout.Path.Payment {
    public func updateAmount(
        amount: Adyen.Checkout.Amount,
        merchantAccount: String,
        adjustAuthType: AdyenCheckoutContracts.API.Payments.Request.UpdateAmount.AdjustAuthType? = nil,
        adjustAuthorisationData: String? = nil,
        applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
        industryUsage: AdyenCheckoutContracts.API.Payments.Request.UpdateAmount.IndustryUsage? = nil,
        lineItems: [Adyen.Checkout.LineItem]? = nil,
        mpiData: Adyen.Checkout.ThreeDSecureData? = nil,
        reference: String? = nil,
        splits: [Adyen.Checkout.Split]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentAmountUpdateResponse {
        try await self.contract.payments.updateAmount(
            paymentPspReference: self.paymentPspReference,
            AdyenCheckoutContracts.API.Payments.Request.UpdateAmountHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.Payments.Request.UpdateAmount(
                amount: amount,
                merchantAccount: merchantAccount,
                adjustAuthType: adjustAuthType,
                adjustAuthorisationData: adjustAuthorisationData,
                applicationInfo: applicationInfo,
                industryUsage: industryUsage,
                lineItems: lineItems,
                mpiData: mpiData,
                reference: reference,
                splits: splits
            )
        )
    }

    public func cancel(
        merchantAccount: String,
        applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
        reference: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentCancelResponse {
        try await self.contract.payments.cancel(
            paymentPspReference: self.paymentPspReference,
            AdyenCheckoutContracts.API.Payments.Request.CancelHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.Payments.Request.Cancel(merchantAccount: merchantAccount, applicationInfo: applicationInfo, reference: reference)
        )
    }

    public func capture(
        amount: Adyen.Checkout.Amount,
        merchantAccount: String,
        applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
        enhancedSchemeData: Adyen.Checkout.EnhancedSchemeData? = nil,
        lineItems: [Adyen.Checkout.LineItem]? = nil,
        platformChargebackLogic: Adyen.Checkout.PlatformChargebackLogic? = nil,
        reference: String? = nil,
        splits: [Adyen.Checkout.Split]? = nil,
        subMerchants: [Adyen.Checkout.SubMerchantInfo]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentCaptureResponse {
        try await self.contract.payments.capture(
            paymentPspReference: self.paymentPspReference,
            AdyenCheckoutContracts.API.Payments.Request.CaptureHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.Payments.Request.Capture(
                amount: amount,
                merchantAccount: merchantAccount,
                applicationInfo: applicationInfo,
                enhancedSchemeData: enhancedSchemeData,
                lineItems: lineItems,
                platformChargebackLogic: platformChargebackLogic,
                reference: reference,
                splits: splits,
                subMerchants: subMerchants
            )
        )
    }

    public func refund(
        amount: Adyen.Checkout.Amount,
        merchantAccount: String,
        applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
        capturePspReference: String? = nil,
        enhancedSchemeData: Adyen.Checkout.EnhancedSchemeData? = nil,
        lineItems: [Adyen.Checkout.LineItem]? = nil,
        merchantRefundReason: AdyenCheckoutContracts.API.Payments.Request.Refund.MerchantRefundReason? = nil,
        reference: String? = nil,
        splits: [Adyen.Checkout.Split]? = nil,
        store: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentRefundResponse {
        try await self.contract.payments.refund(
            paymentPspReference: self.paymentPspReference,
            AdyenCheckoutContracts.API.Payments.Request.RefundHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.Payments.Request.Refund(
                amount: amount,
                merchantAccount: merchantAccount,
                applicationInfo: applicationInfo,
                capturePspReference: capturePspReference,
                enhancedSchemeData: enhancedSchemeData,
                lineItems: lineItems,
                merchantRefundReason: merchantRefundReason,
                reference: reference,
                splits: splits,
                store: store
            )
        )
    }

    public func reverse(
        merchantAccount: String,
        applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
        reference: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentReversalResponse {
        try await self.contract.payments.reverse(
            paymentPspReference: self.paymentPspReference,
            AdyenCheckoutContracts.API.Payments.Request.ReverseHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.Payments.Request.Reverse(merchantAccount: merchantAccount, applicationInfo: applicationInfo, reference: reference)
        )
    }
}
