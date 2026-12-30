#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `The address of a host in an environment`() {
            let environment = Adyen.Environment.live(prefix: "a", region: .europe)
            Self.record("Adyen.Host.address(in:)", expected: 2) {
                Benchmark.consume(Adyen.Host.checkout.address(in: environment))
            }
        }
    }
#endif
