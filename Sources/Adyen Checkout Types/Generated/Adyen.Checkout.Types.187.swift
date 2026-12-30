import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PixPayByBankRiskSignals: Hashable, Sendable, JSON.Coded {
        @Named("confidenceScore")
        public var confidenceScore: Adyen.Checkout.ConfidenceScore?
        @Named("elapsedTimeSinceBoot")
        public var elapsedTimeSinceBoot: Int64?
        @Named("isRootedDevice")
        public var isRootedDevice: Bool?
        public var language: String?
        @Named("osVersion")
        public var osVersion: String?
        @Named("screenBrightness")
        public var screenBrightness: Int32?
        @Named("screenDimensions")
        public var screenDimensions: Adyen.Checkout.ScreenDimensions?
        @Named("userTimeZoneOffset")
        public var userTimeZoneOffset: Int32?

        public init(
            confidenceScore: Adyen.Checkout.ConfidenceScore? = nil,
            elapsedTimeSinceBoot: Int64? = nil,
            isRootedDevice: Bool? = nil,
            language: String? = nil,
            osVersion: String? = nil,
            screenBrightness: Int32? = nil,
            screenDimensions: Adyen.Checkout.ScreenDimensions? = nil,
            userTimeZoneOffset: Int32? = nil
        ) {
            self.confidenceScore = confidenceScore
            self.elapsedTimeSinceBoot = elapsedTimeSinceBoot
            self.isRootedDevice = isRootedDevice
            self.language = language
            self.osVersion = osVersion
            self.screenBrightness = screenBrightness
            self.screenDimensions = screenDimensions
            self.userTimeZoneOffset = userTimeZoneOffset
        }
    }
}
