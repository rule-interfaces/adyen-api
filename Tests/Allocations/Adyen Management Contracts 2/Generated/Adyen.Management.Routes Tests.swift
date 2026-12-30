#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Management_Contracts_2
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenManagementContracts2.Merchants.ApiCredentials.AllowedOrigins.List.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.ApiCredentials.AllowedOrigins.List.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.ApiCredentials.AllowedOrigins.Create.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.ApiCredentials.AllowedOrigins.Create.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.ApiCredentials.AllowedOrigins.Get.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.ApiCredentials.AllowedOrigins.Get.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.ApiCredentials.AllowedOrigins.Delete.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.ApiCredentials.AllowedOrigins.Delete.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.ApiCredentials.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.ApiCredentials.List.route) }
            Self.record("AdyenManagementContracts2.Merchants.ApiCredentials.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.ApiCredentials.Create.route) }
            Self.record("AdyenManagementContracts2.Merchants.ApiCredentials.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.ApiCredentials.Get.route) }
            Self.record("AdyenManagementContracts2.Merchants.ApiCredentials.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.ApiCredentials.Update.route) }
            Self.record("AdyenManagementContracts2.Merchants.ApiCredentials.GenerateApiKey.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.ApiCredentials.GenerateApiKey.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.ApiCredentials.GenerateClientKey.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.ApiCredentials.GenerateClientKey.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.BillingEntities.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.BillingEntities.List.route) }
            Self.record("AdyenManagementContracts2.Merchants.PaymentMethodSettings.GetApplePayDomains.Run.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.PaymentMethodSettings.GetApplePayDomains.Run.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.PaymentMethodSettings.List.route", expected: 3) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.PaymentMethodSettings.List.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.PaymentMethodSettings.Create.route", expected: 3) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.PaymentMethodSettings.Create.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.PaymentMethodSettings.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.PaymentMethodSettings.Get.route) }
            Self.record("AdyenManagementContracts2.Merchants.PaymentMethodSettings.Update.route", expected: 3) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.PaymentMethodSettings.Update.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.PaymentMethodSettings.AddApplePayDomains.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.PaymentMethodSettings.AddApplePayDomains.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.PayoutSettings.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.PayoutSettings.List.route) }
            Self.record("AdyenManagementContracts2.Merchants.PayoutSettings.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.PayoutSettings.Create.route) }
            Self.record("AdyenManagementContracts2.Merchants.PayoutSettings.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.PayoutSettings.Get.route) }
            Self.record("AdyenManagementContracts2.Merchants.PayoutSettings.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.PayoutSettings.Update.route) }
            Self.record("AdyenManagementContracts2.Merchants.PayoutSettings.Delete.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.PayoutSettings.Delete.route) }
            Self.record("AdyenManagementContracts2.Merchants.ShippingLocations.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.ShippingLocations.List.route) }
            Self.record("AdyenManagementContracts2.Merchants.ShippingLocations.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.ShippingLocations.Create.route) }
            Self.record("AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Update.route", expected: 5) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Update.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.Update.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.Update.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.Delete.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.Delete.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.SplitConfigurations.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.SplitConfigurations.List.route) }
            Self.record("AdyenManagementContracts2.Merchants.SplitConfigurations.Create.route", expected: 3) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.SplitConfigurations.Create.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.SplitConfigurations.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.SplitConfigurations.Get.route) }
            Self.record("AdyenManagementContracts2.Merchants.SplitConfigurations.CreateRule.route", expected: 3) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.SplitConfigurations.CreateRule.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.SplitConfigurations.Update.route", expected: 3) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.SplitConfigurations.Update.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.SplitConfigurations.Delete.route", expected: 3) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.SplitConfigurations.Delete.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.Stores.TerminalLogos.Get.route", expected: 4) { Benchmark.consume(AdyenManagementContracts2.Merchants.Stores.TerminalLogos.Get.route) }
            Self.record("AdyenManagementContracts2.Merchants.Stores.TerminalLogos.Update.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.Stores.TerminalLogos.Update.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.Stores.TerminalSettings.Get.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.Stores.TerminalSettings.Get.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.Stores.TerminalSettings.Update.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.Stores.TerminalSettings.Update.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.Stores.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.Stores.List.route) }
            Self.record("AdyenManagementContracts2.Merchants.Stores.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.Stores.Create.route) }
            Self.record("AdyenManagementContracts2.Merchants.Stores.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.Stores.Get.route) }
            Self.record("AdyenManagementContracts2.Merchants.Stores.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.Stores.Update.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalLogos.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalLogos.Get.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalLogos.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalLogos.Update.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalModels.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalModels.List.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalOrders.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalOrders.List.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalOrders.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalOrders.Create.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalOrders.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalOrders.Get.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalOrders.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalOrders.Update.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalOrders.Cancel.route", expected: 4) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalOrders.Cancel.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalProducts.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalProducts.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("AdyenManagementContracts2.Merchants.TerminalSettings.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalSettings.Get.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalSettings.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalSettings.Update.route) }
            Self.record("AdyenManagementContracts2.Merchants.Users.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.Users.List.route) }
            Self.record("AdyenManagementContracts2.Merchants.Users.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.Users.Create.route) }
            Self.record("AdyenManagementContracts2.Merchants.Users.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.Users.Get.route) }
            Self.record("AdyenManagementContracts2.Merchants.Users.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.Users.Update.route) }
            Self.record("AdyenManagementContracts2.Merchants.Webhooks.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.Webhooks.List.route) }
            Self.record("AdyenManagementContracts2.Merchants.Webhooks.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.Webhooks.Create.route) }
            Self.record("AdyenManagementContracts2.Merchants.Webhooks.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.Webhooks.Get.route) }
            Self.record("AdyenManagementContracts2.Merchants.Webhooks.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.Webhooks.Update.route) }
            Self.record("AdyenManagementContracts2.Merchants.Webhooks.Delete.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.Webhooks.Delete.route) }
            Self.record("AdyenManagementContracts2.Merchants.Webhooks.GenerateHmac.route", expected: 4) { Benchmark.consume(AdyenManagementContracts2.Merchants.Webhooks.GenerateHmac.route) }
            Self.record("AdyenManagementContracts2.Merchants.Webhooks.Test.route", expected: 4) { Benchmark.consume(AdyenManagementContracts2.Merchants.Webhooks.Test.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalThemes.Unapply.Run.route", expected: 3) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalThemes.Unapply.Run.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Replace.Run.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Replace.Run.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Create.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Create.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Delete.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Delete.route)
            }
            Self.record("AdyenManagementContracts2.Merchants.TerminalThemes.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalThemes.List.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalThemes.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalThemes.Create.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalThemes.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalThemes.Get.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalThemes.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalThemes.Update.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalThemes.Delete.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalThemes.Delete.route) }
            Self.record("AdyenManagementContracts2.Merchants.TerminalThemes.Apply.route", expected: 4) { Benchmark.consume(AdyenManagementContracts2.Merchants.TerminalThemes.Apply.route) }
            Self.record("AdyenManagementContracts2.Merchants.List.route", expected: 2) { Benchmark.consume(AdyenManagementContracts2.Merchants.List.route) }
            Self.record("AdyenManagementContracts2.Merchants.Create.route", expected: 2) { Benchmark.consume(AdyenManagementContracts2.Merchants.Create.route) }
            Self.record("AdyenManagementContracts2.Merchants.Get.route", expected: 2) { Benchmark.consume(AdyenManagementContracts2.Merchants.Get.route) }
            Self.record("AdyenManagementContracts2.Merchants.Activate.route", expected: 3) { Benchmark.consume(AdyenManagementContracts2.Merchants.Activate.route) }
        }
    }
#endif
