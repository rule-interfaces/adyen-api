#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Legal_Entity
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenLegalEntityContracts.API.BusinessLines.Create.route", expected: 2) { Benchmark.consume(AdyenLegalEntityContracts.API.BusinessLines.Create.route) }
            Self.record("AdyenLegalEntityContracts.API.BusinessLines.Get.route", expected: 2) { Benchmark.consume(AdyenLegalEntityContracts.API.BusinessLines.Get.route) }
            Self.record("AdyenLegalEntityContracts.API.BusinessLines.Update.route", expected: 2) { Benchmark.consume(AdyenLegalEntityContracts.API.BusinessLines.Update.route) }
            Self.record("AdyenLegalEntityContracts.API.BusinessLines.Delete.route", expected: 2) { Benchmark.consume(AdyenLegalEntityContracts.API.BusinessLines.Delete.route) }
            Self.record("AdyenLegalEntityContracts.API.Documents.Create.route", expected: 2) { Benchmark.consume(AdyenLegalEntityContracts.API.Documents.Create.route) }
            Self.record("AdyenLegalEntityContracts.API.Documents.Get.route", expected: 2) { Benchmark.consume(AdyenLegalEntityContracts.API.Documents.Get.route) }
            Self.record("AdyenLegalEntityContracts.API.Documents.Update.route", expected: 2) { Benchmark.consume(AdyenLegalEntityContracts.API.Documents.Update.route) }
            Self.record("AdyenLegalEntityContracts.API.Documents.Delete.route", expected: 2) { Benchmark.consume(AdyenLegalEntityContracts.API.Documents.Delete.route) }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.AcceptedTermsOfServiceDocument.Get.route", expected: 3) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.AcceptedTermsOfServiceDocument.Get.route)
            }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.BusinessLines.List.route", expected: 3) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.BusinessLines.List.route)
            }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates.Run.route", expected: 5) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates.Run.route)
            }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SignPciTemplates.Run.route", expected: 5) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SignPciTemplates.Run.route)
            }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired.Create.route", expected: 4) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired.Create.route)
            }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.List.route", expected: 3) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.List.route)
            }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.Get.route", expected: 3) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.Get.route)
            }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Create.route", expected: 3) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Create.route)
            }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Update.route", expected: 3) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Update.route)
            }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.TermsOfServiceAcceptanceInfos.List.route", expected: 3) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.TermsOfServiceAcceptanceInfos.List.route)
            }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.TermsOfServiceStatus.Get.route", expected: 3) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.TermsOfServiceStatus.Get.route)
            }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.Create.route", expected: 2) { Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.Create.route) }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.Get.route", expected: 2) { Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.Get.route) }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.Update.route", expected: 2) { Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.Update.route) }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.CheckTaxElectronicDeliveryConsent.route", expected: 3) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.CheckTaxElectronicDeliveryConsent.route)
            }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.CheckVerificationErrors.route", expected: 3) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.CheckVerificationErrors.route)
            }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.ConfirmDataReview.route", expected: 3) { Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.ConfirmDataReview.route) }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.CreateOnboardingLink.route", expected: 3) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.CreateOnboardingLink.route)
            }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.SetTaxElectronicDeliveryConsent.route", expected: 3) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.SetTaxElectronicDeliveryConsent.route)
            }
            Self.record("AdyenLegalEntityContracts.API.LegalEntities.RequestPeriodicReview.route", expected: 3) {
                Benchmark.consume(AdyenLegalEntityContracts.API.LegalEntities.RequestPeriodicReview.route)
            }
            Self.record("AdyenLegalEntityContracts.API.Themes.List.route", expected: 2) { Benchmark.consume(AdyenLegalEntityContracts.API.Themes.List.route) }
            Self.record("AdyenLegalEntityContracts.API.Themes.Get.route", expected: 2) { Benchmark.consume(AdyenLegalEntityContracts.API.Themes.Get.route) }
            Self.record("AdyenLegalEntityContracts.API.TransferInstruments.Create.route", expected: 3) { Benchmark.consume(AdyenLegalEntityContracts.API.TransferInstruments.Create.route) }
            Self.record("AdyenLegalEntityContracts.API.TransferInstruments.Get.route", expected: 3) { Benchmark.consume(AdyenLegalEntityContracts.API.TransferInstruments.Get.route) }
            Self.record("AdyenLegalEntityContracts.API.TransferInstruments.Update.route", expected: 3) { Benchmark.consume(AdyenLegalEntityContracts.API.TransferInstruments.Update.route) }
            Self.record("AdyenLegalEntityContracts.API.TransferInstruments.Delete.route", expected: 3) { Benchmark.consume(AdyenLegalEntityContracts.API.TransferInstruments.Delete.route) }
        }
    }
#endif
