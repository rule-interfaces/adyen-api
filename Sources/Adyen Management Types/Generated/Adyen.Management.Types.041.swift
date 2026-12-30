import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceiptPrinting: Hashable, Sendable, JSON.Coded {
        @Named("merchantApproved")
        public var merchantApproved: Bool?
        @Named("merchantCancelled")
        public var merchantCancelled: Bool?
        @Named("merchantCaptureApproved")
        public var merchantCaptureApproved: Bool?
        @Named("merchantCaptureRefused")
        public var merchantCaptureRefused: Bool?
        @Named("merchantRefundApproved")
        public var merchantRefundApproved: Bool?
        @Named("merchantRefundRefused")
        public var merchantRefundRefused: Bool?
        @Named("merchantRefused")
        public var merchantRefused: Bool?
        @Named("merchantVoid")
        public var merchantVoid: Bool?
        @Named("shopperApproved")
        public var shopperApproved: Bool?
        @Named("shopperCancelled")
        public var shopperCancelled: Bool?
        @Named("shopperCaptureApproved")
        public var shopperCaptureApproved: Bool?
        @Named("shopperCaptureRefused")
        public var shopperCaptureRefused: Bool?
        @Named("shopperRefundApproved")
        public var shopperRefundApproved: Bool?
        @Named("shopperRefundRefused")
        public var shopperRefundRefused: Bool?
        @Named("shopperRefused")
        public var shopperRefused: Bool?
        @Named("shopperVoid")
        public var shopperVoid: Bool?

        public init(
            merchantApproved: Bool? = nil,
            merchantCancelled: Bool? = nil,
            merchantCaptureApproved: Bool? = nil,
            merchantCaptureRefused: Bool? = nil,
            merchantRefundApproved: Bool? = nil,
            merchantRefundRefused: Bool? = nil,
            merchantRefused: Bool? = nil,
            merchantVoid: Bool? = nil,
            shopperApproved: Bool? = nil,
            shopperCancelled: Bool? = nil,
            shopperCaptureApproved: Bool? = nil,
            shopperCaptureRefused: Bool? = nil,
            shopperRefundApproved: Bool? = nil,
            shopperRefundRefused: Bool? = nil,
            shopperRefused: Bool? = nil,
            shopperVoid: Bool? = nil
        ) {
            self.merchantApproved = merchantApproved
            self.merchantCancelled = merchantCancelled
            self.merchantCaptureApproved = merchantCaptureApproved
            self.merchantCaptureRefused = merchantCaptureRefused
            self.merchantRefundApproved = merchantRefundApproved
            self.merchantRefundRefused = merchantRefundRefused
            self.merchantRefused = merchantRefused
            self.merchantVoid = merchantVoid
            self.shopperApproved = shopperApproved
            self.shopperCancelled = shopperCancelled
            self.shopperCaptureApproved = shopperCaptureApproved
            self.shopperCaptureRefused = shopperCaptureRefused
            self.shopperRefundApproved = shopperRefundApproved
            self.shopperRefundRefused = shopperRefundRefused
            self.shopperRefused = shopperRefused
            self.shopperVoid = shopperVoid
        }
    }
}
