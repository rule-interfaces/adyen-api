import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputBarcode: Hashable, Sendable, JSON.Coded {
        @Named("BarcodeValue")
        public var barcodeValue: String

        public init(barcodeValue: String) {
            self.barcodeValue = barcodeValue
        }
    }
}
