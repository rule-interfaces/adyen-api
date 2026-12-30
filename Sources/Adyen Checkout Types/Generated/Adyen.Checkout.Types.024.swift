import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutForwardRequestOptions: Hashable, Sendable, JSON.Coded {
        @Named("accountUpdate")
        public var accountUpdate: Bool?
        @Named("dryRun")
        public var dryRun: Bool?
        @Named("networkToken")
        public var networkToken: Adyen.Checkout.CheckoutNetworkTokenOption?
        @Named("networkTxReferencePaths")
        public var networkTxReferencePaths: [String]?
        public var tokenize: Bool?
        @Named("transactionLinkIdPaths")
        public var transactionLinkIdPaths: [String]?

        public init(
            accountUpdate: Bool? = nil,
            dryRun: Bool? = nil,
            networkToken: Adyen.Checkout.CheckoutNetworkTokenOption? = nil,
            networkTxReferencePaths: [String]? = nil,
            tokenize: Bool? = nil,
            transactionLinkIdPaths: [String]? = nil
        ) {
            self.accountUpdate = accountUpdate
            self.dryRun = dryRun
            self.networkToken = networkToken
            self.networkTxReferencePaths = networkTxReferencePaths
            self.tokenize = tokenize
            self.transactionLinkIdPaths = transactionLinkIdPaths
        }
    }
}
