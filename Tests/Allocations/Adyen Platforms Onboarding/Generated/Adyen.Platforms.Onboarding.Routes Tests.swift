#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Platforms_Onboarding
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenPlatformsOnboardingContracts.API.GetOnboardingUrl.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsOnboardingContracts.API.GetOnboardingUrl.Run.route) }
            Self.record("AdyenPlatformsOnboardingContracts.API.GetPciQuestionnaireUrl.Run.route", expected: 3) {
                Benchmark.consume(AdyenPlatformsOnboardingContracts.API.GetPciQuestionnaireUrl.Run.route)
            }
        }
    }
#endif
