#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Webhooks_Transactions_Types
    import Benchmark
    import Byte
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `A choice is read from a flag`() {
            let choice = Adyen.Webhooks.Transactions.Alternatives<Bool>(read: { _ in true }, write: { _ in JSON.null })
            let bytes: [Byte] = "true".utf8.map(Byte.init(bitPattern:))
            Self.record("Adyen.Webhooks.Transactions.Alternatives.parse(_:)", expected: 0) {
                Self.read(choice, bytes)
            }
        }

        private static func read(_ choice: Adyen.Webhooks.Transactions.Alternatives<Bool>, _ bytes: [Byte]) {
            let span = bytes.span
            var stream = JSON.Span.Stream(span)
            do throws(JSON.Error) {
                Benchmark.consume(try choice.parse(&stream))
            } catch {}
        }
    }
#endif
