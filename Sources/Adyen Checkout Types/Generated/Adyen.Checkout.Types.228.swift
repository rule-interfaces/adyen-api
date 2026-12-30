public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenDimensions: Hashable, Sendable, JSON.Coded {
        public var height: Int32?
        public var width: Int32?

        public init(height: Int32? = nil, width: Int32? = nil) {
            self.height = height
            self.width = width
        }
    }
}
