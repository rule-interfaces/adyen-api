import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisplayRequest: Hashable, Sendable, JSON.Coded {
        @Named("DisplayOutput")
        public var displayOutput: [Adyen.Cloud.Device.DisplayOutput]

        public init(displayOutput: [Adyen.Cloud.Device.DisplayOutput]) {
            self.displayOutput = displayOutput
        }
    }
}
