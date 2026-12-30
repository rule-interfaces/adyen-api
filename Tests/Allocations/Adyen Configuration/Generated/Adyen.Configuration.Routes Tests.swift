#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Configuration
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenConfigurationContracts.API.AccountHolders.BalanceAccounts.List.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.AccountHolders.BalanceAccounts.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.AccountHolders.TaxForms.Get.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.AccountHolders.TaxForms.Get.route) }
            Self.record("AdyenConfigurationContracts.API.AccountHolders.TransactionRules.List.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.AccountHolders.TransactionRules.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.AccountHolders.TaxFormSummary.Get.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.AccountHolders.TaxFormSummary.Get.route)
            }
            Self.record("AdyenConfigurationContracts.API.AccountHolders.Create.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.AccountHolders.Create.route) }
            Self.record("AdyenConfigurationContracts.API.AccountHolders.Get.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.AccountHolders.Get.route) }
            Self.record("AdyenConfigurationContracts.API.AccountHolders.Update.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.AccountHolders.Update.route) }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Executions.List.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Executions.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.List.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.List.route) }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Create.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Create.route) }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Get.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Get.route) }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Update.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Update.route) }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Delete.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Delete.route) }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Executions.List.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Executions.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.List.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Create.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Create.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Get.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Get.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Update.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Update.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Delete.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Delete.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.List.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Create.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Create.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Update.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Update.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Delete.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Delete.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.PaymentInstruments.List.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.PaymentInstruments.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.TransactionRules.List.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.TransactionRules.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve.Run.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve.Run.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.List.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.List.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Create.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Create.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Get.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Get.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Delete.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Delete.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.Create.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.Create.route) }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.CloseSalesDay.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.CloseSalesDay.route) }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.Get.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.Get.route) }
            Self.record("AdyenConfigurationContracts.API.BalanceAccounts.Update.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.BalanceAccounts.Update.route) }
            Self.record("AdyenConfigurationContracts.API.Cardorders.Items.List.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.Cardorders.Items.List.route) }
            Self.record("AdyenConfigurationContracts.API.Cardorders.List.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.Cardorders.List.route) }
            Self.record("AdyenConfigurationContracts.API.GrantAccounts.Get.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.GrantAccounts.Get.route) }
            Self.record("AdyenConfigurationContracts.API.GrantOffers.List.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.GrantOffers.List.route) }
            Self.record("AdyenConfigurationContracts.API.GrantOffers.Get.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.GrantOffers.Get.route) }
            Self.record("AdyenConfigurationContracts.API.NetworkTokens.Get.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.NetworkTokens.Get.route) }
            Self.record("AdyenConfigurationContracts.API.NetworkTokens.Update.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.NetworkTokens.Update.route) }
            Self.record("AdyenConfigurationContracts.API.PaymentInstrumentGroups.TransactionRules.List.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstrumentGroups.TransactionRules.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.PaymentInstrumentGroups.Create.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstrumentGroups.Create.route)
            }
            Self.record("AdyenConfigurationContracts.API.PaymentInstrumentGroups.Get.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstrumentGroups.Get.route) }
            Self.record("AdyenConfigurationContracts.API.PaymentInstruments.Reveal.Run.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstruments.Reveal.Run.route) }
            Self.record("AdyenConfigurationContracts.API.PaymentInstruments.Reveal.Get.route", expected: 4) { Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstruments.Reveal.Get.route) }
            Self.record("AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.List.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Create.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Create.route)
            }
            Self.record("AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Update.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Update.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Delete.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Delete.route)
            }
            Self.record("AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokenActivationData.Get.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokenActivationData.Get.route)
            }
            Self.record("AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokenActivationData.Create.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokenActivationData.Create.route)
            }
            Self.record("AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokens.List.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokens.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.PaymentInstruments.TransactionRules.List.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstruments.TransactionRules.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.PaymentInstruments.Create.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstruments.Create.route) }
            Self.record("AdyenConfigurationContracts.API.PaymentInstruments.Get.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstruments.Get.route) }
            Self.record("AdyenConfigurationContracts.API.PaymentInstruments.Update.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.PaymentInstruments.Update.route) }
            Self.record("AdyenConfigurationContracts.API.Pins.Change.Run.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.Pins.Change.Run.route) }
            Self.record("AdyenConfigurationContracts.API.Pins.Reveal.Run.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.Pins.Reveal.Run.route) }
            Self.record("AdyenConfigurationContracts.API.PublicKey.Get.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.PublicKey.Get.route) }
            Self.record("AdyenConfigurationContracts.API.RegisteredDevices.Associations.Create.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.RegisteredDevices.Associations.Create.route)
            }
            Self.record("AdyenConfigurationContracts.API.RegisteredDevices.Associations.Update.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.RegisteredDevices.Associations.Update.route)
            }
            Self.record("AdyenConfigurationContracts.API.RegisteredDevices.List.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.RegisteredDevices.List.route) }
            Self.record("AdyenConfigurationContracts.API.RegisteredDevices.Create.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.RegisteredDevices.Create.route) }
            Self.record("AdyenConfigurationContracts.API.RegisteredDevices.Update.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.RegisteredDevices.Update.route) }
            Self.record("AdyenConfigurationContracts.API.RegisteredDevices.Delete.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.RegisteredDevices.Delete.route) }
            Self.record("AdyenConfigurationContracts.API.TransactionRules.Create.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.TransactionRules.Create.route) }
            Self.record("AdyenConfigurationContracts.API.TransactionRules.Get.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.TransactionRules.Get.route) }
            Self.record("AdyenConfigurationContracts.API.TransactionRules.Update.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.TransactionRules.Update.route) }
            Self.record("AdyenConfigurationContracts.API.TransactionRules.Delete.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.TransactionRules.Delete.route) }
            Self.record("AdyenConfigurationContracts.API.TransferRoutes.Calculate.Run.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.TransferRoutes.Calculate.Run.route) }
            Self.record("AdyenConfigurationContracts.API.ValidateBankAccountIdentification.Run.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.ValidateBankAccountIdentification.Run.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalancePlatforms.PayoutSchedules.List.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalancePlatforms.PayoutSchedules.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalancePlatforms.PayoutSchedules.Get.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalancePlatforms.PayoutSchedules.Get.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.List.route", expected: 5) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Create.route", expected: 5) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Create.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Get.route", expected: 5) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Get.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Update.route", expected: 5) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Update.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Delete.route", expected: 5) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Delete.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalancePlatforms.AccountHolders.List.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalancePlatforms.AccountHolders.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalancePlatforms.TransactionRules.List.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalancePlatforms.TransactionRules.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.List.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.List.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Create.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Create.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Get.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Get.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Delete.route", expected: 4) {
                Benchmark.consume(AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Delete.route)
            }
            Self.record("AdyenConfigurationContracts.API.BalancePlatforms.Get.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.BalancePlatforms.Get.route) }
            Self.record("AdyenConfigurationContracts.API.Mandates.List.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.Mandates.List.route) }
            Self.record("AdyenConfigurationContracts.API.Mandates.Get.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.Mandates.Get.route) }
            Self.record("AdyenConfigurationContracts.API.Mandates.Update.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.Mandates.Update.route) }
            Self.record("AdyenConfigurationContracts.API.Mandates.Cancel.route", expected: 3) { Benchmark.consume(AdyenConfigurationContracts.API.Mandates.Cancel.route) }
            Self.record("AdyenConfigurationContracts.API.ScaAssociations.List.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.ScaAssociations.List.route) }
            Self.record("AdyenConfigurationContracts.API.ScaAssociations.Update.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.ScaAssociations.Update.route) }
            Self.record("AdyenConfigurationContracts.API.ScaAssociations.Delete.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.ScaAssociations.Delete.route) }
            Self.record("AdyenConfigurationContracts.API.ScaDevices.Create.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.ScaDevices.Create.route) }
            Self.record("AdyenConfigurationContracts.API.ScaDevices.Update.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.ScaDevices.Update.route) }
            Self.record("AdyenConfigurationContracts.API.ScaDevices.Delete.route", expected: 2) { Benchmark.consume(AdyenConfigurationContracts.API.ScaDevices.Delete.route) }
            Self.record("AdyenConfigurationContracts.API.ScaDevices.CreateScaAssociation.route", expected: 3) {
                Benchmark.consume(AdyenConfigurationContracts.API.ScaDevices.CreateScaAssociation.route)
            }
        }
    }
#endif
