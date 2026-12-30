import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputResponse: Hashable, Sendable, JSON.Coded {
        @Named("InputResult")
        public var inputResult: Adyen.Cloud.Device.InputResult
        @Named("OutputResult")
        public var outputResult: Adyen.Cloud.Device.OutputResult?

        public init(inputResult: Adyen.Cloud.Device.InputResult, outputResult: Adyen.Cloud.Device.OutputResult? = nil) {
            self.inputResult = inputResult
            self.outputResult = outputResult
        }
    }
}
