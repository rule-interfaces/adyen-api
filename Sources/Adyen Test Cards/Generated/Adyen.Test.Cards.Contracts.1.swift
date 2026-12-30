public import Adyen_Test_Cards_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenTestCardsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateTestCardRanges: CreateTestCardRanges.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenTestCardsContracts.API.CreateTestCardRanges.RequestValues.CallAsFunction
            ) async throws(Adyen.Test.Cards.Failure) -> Adyen.Test.Cards.CreateTestCardRangesResult
        }
    }
}

extension AdyenTestCardsContracts.API.CreateTestCardRanges: HTTP.Interface {}

extension AdyenTestCardsContracts.API.CreateTestCardRanges.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/services/TestCard/v1/createTestCardRanges"
        HTTP.Body.json(AdyenTestCardsContracts.API.CreateTestCardRanges.RequestValues.CallAsFunction.self)
    }
}

extension AdyenTestCardsContracts.API.CreateTestCardRanges {
    public enum RequestValues {}
}

extension AdyenTestCardsContracts.API.CreateTestCardRanges.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String
        @Named("accountTypeCode")
        public var accountTypeCode: String
        @Named("testCardRanges")
        public var testCardRanges: [Adyen.Test.Cards.TestCardRange]

        public init(accountCode: String, accountTypeCode: String, testCardRanges: [Adyen.Test.Cards.TestCardRange]) {
            self.accountCode = accountCode
            self.accountTypeCode = accountTypeCode
            self.testCardRanges = testCardRanges
        }
    }
}
