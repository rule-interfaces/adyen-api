public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubMerchantData: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: String
        public var mcc: String
        public var name: String

        public init(email: String, id: String, mcc: String, name: String) {
            self.email = email
            self.id = id
            self.mcc = mcc
            self.name = name
        }
    }
}
