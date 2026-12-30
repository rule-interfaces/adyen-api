#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Checkout
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenCheckoutContracts.API.ApplePay.Sessions.Create.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.ApplePay.Sessions.Create.route) }
            Self.record("AdyenCheckoutContracts.API.Cancels.Create.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.Cancels.Create.route) }
            Self.record("AdyenCheckoutContracts.API.CardDetails.Get.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.CardDetails.Get.route) }
            Self.record("AdyenCheckoutContracts.API.DonationCampaigns.List.route", expected: 3) { Benchmark.consume(AdyenCheckoutContracts.API.DonationCampaigns.List.route) }
            Self.record("AdyenCheckoutContracts.API.Donations.Create.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.Donations.Create.route) }
            Self.record("AdyenCheckoutContracts.API.Forward.Run.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.Forward.Run.route) }
            Self.record("AdyenCheckoutContracts.API.Orders.Cancel.Run.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.Orders.Cancel.Run.route) }
            Self.record("AdyenCheckoutContracts.API.Orders.Create.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.Orders.Create.route) }
            Self.record("AdyenCheckoutContracts.API.OriginKeys.Create.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.OriginKeys.Create.route) }
            Self.record("AdyenCheckoutContracts.API.PaymentLinks.Create.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.PaymentLinks.Create.route) }
            Self.record("AdyenCheckoutContracts.API.PaymentLinks.Get.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.PaymentLinks.Get.route) }
            Self.record("AdyenCheckoutContracts.API.PaymentLinks.Update.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.PaymentLinks.Update.route) }
            Self.record("AdyenCheckoutContracts.API.PaymentMethods.Balance.Get.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.PaymentMethods.Balance.Get.route) }
            Self.record("AdyenCheckoutContracts.API.PaymentMethods.List.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.PaymentMethods.List.route) }
            Self.record("AdyenCheckoutContracts.API.Payments.Details.Submit.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.Payments.Details.Submit.route) }
            Self.record("AdyenCheckoutContracts.API.Payments.Create.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.Payments.Create.route) }
            Self.record("AdyenCheckoutContracts.API.Payments.UpdateAmount.route", expected: 3) { Benchmark.consume(AdyenCheckoutContracts.API.Payments.UpdateAmount.route) }
            Self.record("AdyenCheckoutContracts.API.Payments.Cancel.route", expected: 3) { Benchmark.consume(AdyenCheckoutContracts.API.Payments.Cancel.route) }
            Self.record("AdyenCheckoutContracts.API.Payments.Capture.route", expected: 3) { Benchmark.consume(AdyenCheckoutContracts.API.Payments.Capture.route) }
            Self.record("AdyenCheckoutContracts.API.Payments.Refund.route", expected: 3) { Benchmark.consume(AdyenCheckoutContracts.API.Payments.Refund.route) }
            Self.record("AdyenCheckoutContracts.API.Payments.Reverse.route", expected: 3) { Benchmark.consume(AdyenCheckoutContracts.API.Payments.Reverse.route) }
            Self.record("AdyenCheckoutContracts.API.Paypal.UpdateOrder.Run.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.Paypal.UpdateOrder.Run.route) }
            Self.record("AdyenCheckoutContracts.API.Sessions.Create.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.Sessions.Create.route) }
            Self.record("AdyenCheckoutContracts.API.Sessions.Get.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.Sessions.Get.route) }
            Self.record("AdyenCheckoutContracts.API.Sessions.Update.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.Sessions.Update.route) }
            Self.record("AdyenCheckoutContracts.API.StoredPaymentMethods.List.route", expected: 3) { Benchmark.consume(AdyenCheckoutContracts.API.StoredPaymentMethods.List.route) }
            Self.record("AdyenCheckoutContracts.API.StoredPaymentMethods.Create.route", expected: 3) { Benchmark.consume(AdyenCheckoutContracts.API.StoredPaymentMethods.Create.route) }
            Self.record("AdyenCheckoutContracts.API.StoredPaymentMethods.Delete.route", expected: 3) { Benchmark.consume(AdyenCheckoutContracts.API.StoredPaymentMethods.Delete.route) }
            Self.record("AdyenCheckoutContracts.API.CalculateTax.Run.route", expected: 2) { Benchmark.consume(AdyenCheckoutContracts.API.CalculateTax.Run.route) }
            Self.record("AdyenCheckoutContracts.API.ValidateShopperId.Run.route", expected: 3) { Benchmark.consume(AdyenCheckoutContracts.API.ValidateShopperId.Run.route) }
            Self.record("AdyenCheckoutContracts.API.VerifyShopperTaxIdentification.Run.route", expected: 3) { Benchmark.consume(AdyenCheckoutContracts.API.VerifyShopperTaxIdentification.Run.route) }
        }
    }
#endif
