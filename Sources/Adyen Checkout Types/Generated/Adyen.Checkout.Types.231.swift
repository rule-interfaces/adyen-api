import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppIdentifierInfo: Hashable, Sendable, JSON.Coded {
        @Named("androidPackageId")
        public var androidPackageId: String?
        @Named("iosScheme")
        public var iosScheme: String?

        public init(androidPackageId: String? = nil, iosScheme: String? = nil) {
            self.androidPackageId = androidPackageId
            self.iosScheme = iosScheme
        }
    }
}
