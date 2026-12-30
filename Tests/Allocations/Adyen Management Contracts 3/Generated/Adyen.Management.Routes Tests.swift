#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Management_Contracts_3
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenManagementContracts3.Stores.TerminalLogos.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts3.Stores.TerminalLogos.Get.route) }
            Self.record("AdyenManagementContracts3.Stores.TerminalLogos.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts3.Stores.TerminalLogos.Update.route) }
            Self.record("AdyenManagementContracts3.Stores.TerminalSettings.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts3.Stores.TerminalSettings.Get.route) }
            Self.record("AdyenManagementContracts3.Stores.TerminalSettings.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts3.Stores.TerminalSettings.Update.route) }
            Self.record("AdyenManagementContracts3.Stores.TerminalThemes.Unapply.Run.route", expected: 3) { Benchmark.consume(AdyenManagementContracts3.Stores.TerminalThemes.Unapply.Run.route) }
            Self.record("AdyenManagementContracts3.Stores.TerminalThemes.Apply.route", expected: 4) { Benchmark.consume(AdyenManagementContracts3.Stores.TerminalThemes.Apply.route) }
            Self.record("AdyenManagementContracts3.Stores.List.route", expected: 2) { Benchmark.consume(AdyenManagementContracts3.Stores.List.route) }
            Self.record("AdyenManagementContracts3.Stores.Create.route", expected: 2) { Benchmark.consume(AdyenManagementContracts3.Stores.Create.route) }
            Self.record("AdyenManagementContracts3.Stores.Get.route", expected: 2) { Benchmark.consume(AdyenManagementContracts3.Stores.Get.route) }
            Self.record("AdyenManagementContracts3.Stores.Update.route", expected: 2) { Benchmark.consume(AdyenManagementContracts3.Stores.Update.route) }
            Self.record("AdyenManagementContracts3.Terminals.ScheduleActions.Run.route", expected: 2) { Benchmark.consume(AdyenManagementContracts3.Terminals.ScheduleActions.Run.route) }
            Self.record("AdyenManagementContracts3.Terminals.TerminalLogos.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts3.Terminals.TerminalLogos.Get.route) }
            Self.record("AdyenManagementContracts3.Terminals.TerminalLogos.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts3.Terminals.TerminalLogos.Update.route) }
            Self.record("AdyenManagementContracts3.Terminals.TerminalSettings.Get.route", expected: 3) { Benchmark.consume(AdyenManagementContracts3.Terminals.TerminalSettings.Get.route) }
            Self.record("AdyenManagementContracts3.Terminals.TerminalSettings.Update.route", expected: 3) { Benchmark.consume(AdyenManagementContracts3.Terminals.TerminalSettings.Update.route) }
            Self.record("AdyenManagementContracts3.Terminals.TerminalThemes.Unapply.Run.route", expected: 3) {
                Benchmark.consume(AdyenManagementContracts3.Terminals.TerminalThemes.Unapply.Run.route)
            }
            Self.record("AdyenManagementContracts3.Terminals.TerminalThemes.Apply.route", expected: 4) { Benchmark.consume(AdyenManagementContracts3.Terminals.TerminalThemes.Apply.route) }
            Self.record("AdyenManagementContracts3.Terminals.List.route", expected: 2) { Benchmark.consume(AdyenManagementContracts3.Terminals.List.route) }
            Self.record("AdyenManagementContracts3.Terminals.Reassign.route", expected: 3) { Benchmark.consume(AdyenManagementContracts3.Terminals.Reassign.route) }
        }
    }
#endif
