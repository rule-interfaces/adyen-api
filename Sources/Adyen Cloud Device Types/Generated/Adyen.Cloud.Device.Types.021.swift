import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrintRequest: Hashable, Sendable, JSON.Coded {
        @Named("PrintOutput")
        public var printOutput: Adyen.Cloud.Device.PrintOutput

        public init(printOutput: Adyen.Cloud.Device.PrintOutput) {
            self.printOutput = printOutput
        }
    }
}
