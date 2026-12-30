public import Adyen_Capital_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenCapitalContracts.API.Grants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disbursements: Disbursements.Interface, Sendable {
        public protocol Interface {
            func list(grantId: String) async throws(Adyen.Capital.Failure) -> Adyen.Capital.Disbursements
            func get(grantId: String, disbursementId: String) async throws(Adyen.Capital.Failure) -> Adyen.Capital.Disbursement
            func update(
                grantId: String,
                disbursementId: String,
                _ request: AdyenCapitalContracts.API.Grants.Disbursements.Request.Update
            ) async throws(Adyen.Capital.Failure) -> Adyen.Capital.Disbursement
        }
    }
}

extension AdyenCapitalContracts.API.Grants.Disbursements: HTTP.Interface {}

extension AdyenCapitalContracts.API.Grants.Disbursements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "capital/v1/grants"
        \.grantId
        "disbursements"
    }
}

extension AdyenCapitalContracts.API.Grants.Disbursements.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "capital/v1/grants"
        \.grantId
        "disbursements"
        \.disbursementId
    }
}

extension AdyenCapitalContracts.API.Grants.Disbursements.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "capital/v1/grants"
        \.grantId
        "disbursements"
        \.disbursementId
        HTTP.Body.json(AdyenCapitalContracts.API.Grants.Disbursements.Request.Update.self)
    }
}

extension AdyenCapitalContracts.API.Grants.Disbursements {
    public enum Request {}
}

extension AdyenCapitalContracts.API.Grants.Disbursements.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var repayment: Adyen.Capital.DisbursementRepaymentInfoUpdate?

        public init(repayment: Adyen.Capital.DisbursementRepaymentInfoUpdate? = nil) {
            self.repayment = repayment
        }
    }
}
