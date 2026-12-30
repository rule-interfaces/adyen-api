#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Management_Contracts_1
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenManagementContracts1.Companies.AndroidApps.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.AndroidApps.List.route) }
            Self.record("AdyenManagementContracts1.Companies.AndroidApps.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.AndroidApps.Create.route) }
            Self.record("AdyenManagementContracts1.Companies.AndroidApps.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.AndroidApps.Get.route) }
            Self.record("AdyenManagementContracts1.Companies.AndroidApps.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.AndroidApps.Update.route) }
            Self.record("AdyenManagementContracts1.Companies.AndroidCertificates.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.AndroidCertificates.List.route) }
            Self.record("AdyenManagementContracts1.Companies.AndroidCertificates.Create.route", expected: 3) {
                Benchmark.consume(AdyenManagementContracts1.Companies.AndroidCertificates.Create.route)
            }
            Self.record("AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.List.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.List.route)
            }
            Self.record("AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.Create.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.Create.route)
            }
            Self.record("AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.Get.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.Get.route)
            }
            Self.record("AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.Delete.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.Delete.route)
            }
            Self.record("AdyenManagementContracts1.Companies.ApiCredentials.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.ApiCredentials.List.route) }
            Self.record("AdyenManagementContracts1.Companies.ApiCredentials.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.ApiCredentials.Create.route) }
            Self.record("AdyenManagementContracts1.Companies.ApiCredentials.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.ApiCredentials.Get.route) }
            Self.record("AdyenManagementContracts1.Companies.ApiCredentials.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.ApiCredentials.Update.route) }
            Self.record("AdyenManagementContracts1.Companies.ApiCredentials.GenerateApiKey.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts1.Companies.ApiCredentials.GenerateApiKey.route)
            }
            Self.record("AdyenManagementContracts1.Companies.ApiCredentials.GenerateClientKey.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts1.Companies.ApiCredentials.GenerateClientKey.route)
            }
            Self.record("AdyenManagementContracts1.Companies.BillingEntities.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.BillingEntities.List.route) }
            Self.record("AdyenManagementContracts1.Companies.Merchants.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.Merchants.List.route) }
            Self.record("AdyenManagementContracts1.Companies.ShippingLocations.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.ShippingLocations.List.route) }
            Self.record("AdyenManagementContracts1.Companies.ShippingLocations.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.ShippingLocations.Create.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalActions.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalActions.List.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalActions.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalActions.Get.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalLogos.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalLogos.Get.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalLogos.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalLogos.Update.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalModels.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalModels.List.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalOrders.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalOrders.List.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalOrders.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalOrders.Create.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalOrders.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalOrders.Get.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalOrders.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalOrders.Update.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalOrders.Cancel.route", expected: 4) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalOrders.Cancel.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalProducts.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalProducts.List.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalSettings.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalSettings.Get.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalSettings.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalSettings.Update.route) }
            Self.record("AdyenManagementContracts1.Companies.Users.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.Users.List.route) }
            Self.record("AdyenManagementContracts1.Companies.Users.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.Users.Create.route) }
            Self.record("AdyenManagementContracts1.Companies.Users.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.Users.Get.route) }
            Self.record("AdyenManagementContracts1.Companies.Users.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.Users.Update.route) }
            Self.record("AdyenManagementContracts1.Companies.Webhooks.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.Webhooks.List.route) }
            Self.record("AdyenManagementContracts1.Companies.Webhooks.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.Webhooks.Create.route) }
            Self.record("AdyenManagementContracts1.Companies.Webhooks.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.Webhooks.Get.route) }
            Self.record("AdyenManagementContracts1.Companies.Webhooks.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.Webhooks.Update.route) }
            Self.record("AdyenManagementContracts1.Companies.Webhooks.Delete.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.Webhooks.Delete.route) }
            Self.record("AdyenManagementContracts1.Companies.Webhooks.GenerateHmac.route", expected: 4) { Benchmark.consume(AdyenManagementContracts1.Companies.Webhooks.GenerateHmac.route) }
            Self.record("AdyenManagementContracts1.Companies.Webhooks.Test.route", expected: 4) { Benchmark.consume(AdyenManagementContracts1.Companies.Webhooks.Test.route) }
            Self.record("AdyenManagementContracts1.Companies.CampaignManagement.AccountHolders.Get.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts1.Companies.CampaignManagement.AccountHolders.Get.route)
            }
            Self.record("AdyenManagementContracts1.Companies.CampaignManagement.Status.Update.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts1.Companies.CampaignManagement.Status.Update.route)
            }
            Self.record("AdyenManagementContracts1.Companies.CampaignManagement.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.CampaignManagement.Create.route) }
            Self.record("AdyenManagementContracts1.Companies.CampaignManagement.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.CampaignManagement.Update.route) }
            Self.record("AdyenManagementContracts1.Companies.CampaignManagement.Delete.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.CampaignManagement.Delete.route) }
            Self.record("AdyenManagementContracts1.Companies.ClientCertificates.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.ClientCertificates.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("AdyenManagementContracts1.Companies.ClientCertificates.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.ClientCertificates.Create.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalThemes.Unapply.Run.route", expected: 3) {
                Benchmark.consume(AdyenManagementContracts1.Companies.TerminalThemes.Unapply.Run.route)
            }
            Self.record("AdyenManagementContracts1.Companies.TerminalThemes.Assets.Replace.Run.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts1.Companies.TerminalThemes.Assets.Replace.Run.route)
            }
            Self.record("AdyenManagementContracts1.Companies.TerminalThemes.Assets.Create.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts1.Companies.TerminalThemes.Assets.Create.route)
            }
            Self.record("AdyenManagementContracts1.Companies.TerminalThemes.Assets.Delete.route", expected: 4) {
                Benchmark.consume(AdyenManagementContracts1.Companies.TerminalThemes.Assets.Delete.route)
            }
            Self.record("AdyenManagementContracts1.Companies.TerminalThemes.List.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalThemes.List.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalThemes.Create.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalThemes.Create.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalThemes.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalThemes.Get.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalThemes.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalThemes.Update.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalThemes.Delete.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalThemes.Delete.route) }
            Self.record("AdyenManagementContracts1.Companies.TerminalThemes.Apply.route", expected: 4) { Benchmark.consume(AdyenManagementContracts1.Companies.TerminalThemes.Apply.route) }
            Self.record("AdyenManagementContracts1.Companies.List.route", expected: 2) { Benchmark.consume(AdyenManagementContracts1.Companies.List.route) }
            Self.record("AdyenManagementContracts1.Companies.Get.route", expected: 2) { Benchmark.consume(AdyenManagementContracts1.Companies.Get.route) }
            Self.record("AdyenManagementContracts1.Companies.CreateNonprofit.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Companies.CreateNonprofit.route) }
            Self.record("AdyenManagementContracts1.Me.AllowedOrigins.List.route", expected: 2) { Benchmark.consume(AdyenManagementContracts1.Me.AllowedOrigins.List.route) }
            Self.record("AdyenManagementContracts1.Me.AllowedOrigins.Create.route", expected: 2) { Benchmark.consume(AdyenManagementContracts1.Me.AllowedOrigins.Create.route) }
            Self.record("AdyenManagementContracts1.Me.AllowedOrigins.Get.route", expected: 2) { Benchmark.consume(AdyenManagementContracts1.Me.AllowedOrigins.Get.route) }
            Self.record("AdyenManagementContracts1.Me.AllowedOrigins.Delete.route", expected: 2) { Benchmark.consume(AdyenManagementContracts1.Me.AllowedOrigins.Delete.route) }
            Self.record("AdyenManagementContracts1.Me.GenerateClientKey.Run.route", expected: 3) { Benchmark.consume(AdyenManagementContracts1.Me.GenerateClientKey.Run.route) }
            Self.record("AdyenManagementContracts1.Me.Get.route", expected: 2) { Benchmark.consume(AdyenManagementContracts1.Me.Get.route) }
        }
    }
#endif
