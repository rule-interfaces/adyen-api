import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lodging: Hashable, Sendable, JSON.Coded {
        @Named("checkInDate")
        public var checkInDate: String?
        @Named("numberOfNights")
        public var numberOfNights: Int32?

        public init(checkInDate: String? = nil, numberOfNights: Int32? = nil) {
            self.checkInDate = checkInDate
            self.numberOfNights = numberOfNights
        }
    }
}
