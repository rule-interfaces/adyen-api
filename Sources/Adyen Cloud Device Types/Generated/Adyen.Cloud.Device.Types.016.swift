import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputRequest: Hashable, Sendable, JSON.Coded {
        @Named("InputData")
        public var inputData: Adyen.Cloud.Device.InputData
        @Named("DisplayOutput")
        public var displayOutput: Adyen.Cloud.Device.DisplayOutput?

        public init(inputData: Adyen.Cloud.Device.InputData, displayOutput: Adyen.Cloud.Device.DisplayOutput? = nil) {
            self.inputData = inputData
            self.displayOutput = displayOutput
        }
    }
}
