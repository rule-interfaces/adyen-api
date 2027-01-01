#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Cloud_Device_Types
    import Benchmark
    import Byte
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Adyen.Cloud.Device.Indirect.init(_:)", expected: 1) { Benchmark.consume(Adyen.Cloud.Device.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Adyen.Cloud.Device.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Adyen.Cloud.Device.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Adyen.Cloud.Device.Indirect<Swift.Int64>.coder
                let value = Adyen.Cloud.Device.Indirect<Swift.Int64>(1)
                var buffer = Adyen.Cloud.Device.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Adyen.Cloud.Device.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
