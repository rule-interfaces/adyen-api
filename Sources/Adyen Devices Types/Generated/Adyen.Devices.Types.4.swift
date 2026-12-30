public import JSON
public import JSON_Macros

extension Adyen.Devices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDevicesLinksElement: Hashable, Sendable, JSON.Coded {
        public var href: String

        public init(href: String) {
            self.href = href
        }
    }
}
