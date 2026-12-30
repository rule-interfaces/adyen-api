#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `The address of a live host, whose text outgrows its first buffer twice`() {
            let environment = Adyen.Environment.live(prefix: "a", region: .europe)
            Self.record("Adyen.Host.address(in:)", expected: 3) {
                Benchmark.consume(Adyen.Host.checkout.address(in: environment))
            }
        }
    }
#endif
