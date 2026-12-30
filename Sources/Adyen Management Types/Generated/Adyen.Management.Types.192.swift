import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookLinks: Hashable, Sendable, JSON.Coded {
        @Named("generateHmac")
        public var generateHmac: Adyen.Management.LinksElement
        public var `self`: Adyen.Management.LinksElement
        @Named("testWebhook")
        public var testWebhook: Adyen.Management.LinksElement
        public var company: Adyen.Management.LinksElement?
        public var merchant: Adyen.Management.LinksElement?

        public init(
            generateHmac: Adyen.Management.LinksElement,
            self _self: Adyen.Management.LinksElement,
            testWebhook: Adyen.Management.LinksElement,
            company: Adyen.Management.LinksElement? = nil,
            merchant: Adyen.Management.LinksElement? = nil
        ) {
            self.generateHmac = generateHmac
            self.`self` = _self
            self.testWebhook = testWebhook
            self.company = company
            self.merchant = merchant
        }
    }
}
