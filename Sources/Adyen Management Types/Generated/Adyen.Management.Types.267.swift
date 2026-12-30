import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JapaneseLocalizedAddressFields: Hashable, Sendable, JSON.Coded {
        public var city: String
        public var line1: String
        public var prefecture: String
        public var building: String?
        public var district: String?
        @Named("postalCode")
        public var postalCode: String?

        public init(city: String, line1: String, prefecture: String, building: String? = nil, district: String? = nil, postalCode: String? = nil) {
            self.city = city
            self.line1 = line1
            self.prefecture = prefecture
            self.building = building
            self.district = district
            self.postalCode = postalCode
        }
    }
}
