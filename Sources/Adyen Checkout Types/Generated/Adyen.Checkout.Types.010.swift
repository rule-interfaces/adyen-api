import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserInfo: Hashable, Sendable, JSON.Coded {
        @Named("acceptHeader")
        public var acceptHeader: String
        @Named("colorDepth")
        public var colorDepth: Int32
        @Named("javaEnabled")
        public var javaEnabled: Bool
        public var language: String
        @Named("screenHeight")
        public var screenHeight: Int32
        @Named("screenWidth")
        public var screenWidth: Int32
        @Named("timeZoneOffset")
        public var timeZoneOffset: Int32
        @Named("userAgent")
        public var userAgent: String
        @Named("javaScriptEnabled")
        public var javaScriptEnabled: Bool?

        public init(
            acceptHeader: String,
            colorDepth: Int32,
            javaEnabled: Bool,
            language: String,
            screenHeight: Int32,
            screenWidth: Int32,
            timeZoneOffset: Int32,
            userAgent: String,
            javaScriptEnabled: Bool? = nil
        ) {
            self.acceptHeader = acceptHeader
            self.colorDepth = colorDepth
            self.javaEnabled = javaEnabled
            self.language = language
            self.screenHeight = screenHeight
            self.screenWidth = screenWidth
            self.timeZoneOffset = timeZoneOffset
            self.userAgent = userAgent
            self.javaScriptEnabled = javaScriptEnabled
        }
    }
}
