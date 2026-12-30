public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingLocationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Management.ShippingLocation]?

        public init(data: [Adyen.Management.ShippingLocation]? = nil) {
            self.data = data
        }
    }
}
