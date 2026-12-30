#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Platforms_Notification
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenPlatformsNotificationContracts.API.CreateNotificationConfiguration.Run.route", expected: 3) {
                Benchmark.consume(AdyenPlatformsNotificationContracts.API.CreateNotificationConfiguration.Run.route)
            }
            Self.record("AdyenPlatformsNotificationContracts.API.DeleteNotificationConfigurations.Run.route", expected: 3) {
                Benchmark.consume(AdyenPlatformsNotificationContracts.API.DeleteNotificationConfigurations.Run.route)
            }
            Self.record("AdyenPlatformsNotificationContracts.API.GetNotificationConfiguration.Run.route", expected: 3) {
                Benchmark.consume(AdyenPlatformsNotificationContracts.API.GetNotificationConfiguration.Run.route)
            }
            Self.record("AdyenPlatformsNotificationContracts.API.GetNotificationConfigurationList.Run.route", expected: 3) {
                Benchmark.consume(AdyenPlatformsNotificationContracts.API.GetNotificationConfigurationList.Run.route)
            }
            Self.record("AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration.Run.route", expected: 3) {
                Benchmark.consume(AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration.Run.route)
            }
            Self.record("AdyenPlatformsNotificationContracts.API.UpdateNotificationConfiguration.Run.route", expected: 3) {
                Benchmark.consume(AdyenPlatformsNotificationContracts.API.UpdateNotificationConfiguration.Run.route)
            }
        }
    }
#endif
