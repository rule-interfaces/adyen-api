import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AreaSize: Hashable, Sendable, JSON.Coded {
        @Named("X")
        public var x: String
        @Named("Y")
        public var y: String

        public init(x: String, y: String) {
            self.x = x
            self.y = y
        }
    }
}
