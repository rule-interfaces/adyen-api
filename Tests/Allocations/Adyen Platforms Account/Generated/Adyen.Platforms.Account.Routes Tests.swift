#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Platforms_Account
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenPlatformsAccountContracts.API.CheckAccountHolder.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsAccountContracts.API.CheckAccountHolder.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.CloseAccount.Run.route", expected: 2) { Benchmark.consume(AdyenPlatformsAccountContracts.API.CloseAccount.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.CloseAccountHolder.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsAccountContracts.API.CloseAccountHolder.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.CloseStores.Run.route", expected: 2) { Benchmark.consume(AdyenPlatformsAccountContracts.API.CloseStores.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.CreateAccount.Run.route", expected: 2) { Benchmark.consume(AdyenPlatformsAccountContracts.API.CreateAccount.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.CreateAccountHolder.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsAccountContracts.API.CreateAccountHolder.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.DeleteBankAccounts.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsAccountContracts.API.DeleteBankAccounts.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.DeleteLegalArrangements.Run.route", expected: 3) {
                Benchmark.consume(AdyenPlatformsAccountContracts.API.DeleteLegalArrangements.Run.route)
            }
            Self.record("AdyenPlatformsAccountContracts.API.DeletePayoutMethods.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsAccountContracts.API.DeletePayoutMethods.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.DeleteShareholders.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsAccountContracts.API.DeleteShareholders.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.DeleteSignatories.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsAccountContracts.API.DeleteSignatories.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.GetAccountHolder.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsAccountContracts.API.GetAccountHolder.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.GetTaxForm.Run.route", expected: 2) { Benchmark.consume(AdyenPlatformsAccountContracts.API.GetTaxForm.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.GetUploadedDocuments.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsAccountContracts.API.GetUploadedDocuments.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.SuspendAccountHolder.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsAccountContracts.API.SuspendAccountHolder.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.UnSuspendAccountHolder.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsAccountContracts.API.UnSuspendAccountHolder.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.UpdateAccount.Run.route", expected: 2) { Benchmark.consume(AdyenPlatformsAccountContracts.API.UpdateAccount.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.UpdateAccountHolder.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsAccountContracts.API.UpdateAccountHolder.Run.route) }
            Self.record("AdyenPlatformsAccountContracts.API.UpdateAccountHolderState.Run.route", expected: 3) {
                Benchmark.consume(AdyenPlatformsAccountContracts.API.UpdateAccountHolderState.Run.route)
            }
            Self.record("AdyenPlatformsAccountContracts.API.UploadDocument.Run.route", expected: 2) { Benchmark.consume(AdyenPlatformsAccountContracts.API.UploadDocument.Run.route) }
        }
    }
#endif
