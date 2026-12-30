public import Adyen_Open_Banking_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Open.Banking.Path.AccountVerification {
    public struct Report: Sendable {
        package let contract: AdyenOpenBankingContracts.API
        package let code: String
    }
}

extension Adyen.Open.Banking.Path.AccountVerification {
    public func report(_ code: String) -> Adyen.Open.Banking.Path.AccountVerification.Report { .init(contract: contract, code: code) }
}

extension Adyen.Open.Banking.Path.AccountVerification.Report {
    public func get() async throws(Adyen.Open.Banking.Failure) -> Adyen.Open.Banking.AccountVerificationReportResponse {
        try await self.contract.accountVerification.reports.get(code: self.code).body
    }

    public func getReply() async throws(Adyen.Open.Banking.Failure)
        -> HTTP.Reply.Message<AdyenOpenBankingContracts.API.AccountVerification.Reports.Reply.GetHeaders, Adyen.Open.Banking.AccountVerificationReportResponse>
    {
        try await self.contract.accountVerification.reports.get(code: self.code)
    }
}
