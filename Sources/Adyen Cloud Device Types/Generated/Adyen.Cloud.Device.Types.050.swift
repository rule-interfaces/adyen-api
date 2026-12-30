import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisplayResponse: Hashable, Sendable, JSON.Coded {
        @Named("OutputResult")
        public var outputResult: [Adyen.Cloud.Device.OutputResult]

        public init(outputResult: [Adyen.Cloud.Device.OutputResult]) {
            self.outputResult = outputResult
        }
    }
}
