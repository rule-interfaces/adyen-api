import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalizedInformation: Hashable, Sendable, JSON.Coded {
        @Named("localShopperStatement")
        public var localShopperStatement: [Adyen.Management.LocalShopperStatement]
        @Named("localStoreName")
        public var localStoreName: [Adyen.Management.LocalStoreName]?
        @Named("localizedAddress")
        public var localizedAddress: [Adyen.Management.JapaneseLocalizedAddress]?

        public init(
            localShopperStatement: [Adyen.Management.LocalShopperStatement],
            localStoreName: [Adyen.Management.LocalStoreName]? = nil,
            localizedAddress: [Adyen.Management.JapaneseLocalizedAddress]? = nil
        ) {
            self.localShopperStatement = localShopperStatement
            self.localStoreName = localStoreName
            self.localizedAddress = localizedAddress
        }
    }
}
