public import Adyen_Management_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenManagementContracts1.Companies.CampaignManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountHolders: AccountHolders.Interface, Sendable {
        public protocol Interface {
            func get(
                companyId: String,
                accountHolderId: String,
                _ query: AdyenManagementContracts1.Companies.CampaignManagement.AccountHolders.Request.GetQuery
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.ListDonationCampaignsResponse
        }
    }
}

extension AdyenManagementContracts1.Companies.CampaignManagement.AccountHolders: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.CampaignManagement.AccountHolders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "campaignManagement/accountHolders"
        \.accountHolderId
        HTTP.Query.form(AdyenManagementContracts1.Companies.CampaignManagement.AccountHolders.Request.GetQuery.self)
    }
}

extension AdyenManagementContracts1.Companies.CampaignManagement.AccountHolders {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.CampaignManagement.AccountHolders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var status: String?
        @Named("pageNumber")
        public var pageNumber: Int32?
        @Named("pageSize")
        public var pageSize: Int32?

        public init(status: String? = nil, pageNumber: Int32? = nil, pageSize: Int32? = nil) {
            self.status = status
            self.pageNumber = pageNumber
            self.pageSize = pageSize
        }
    }
}
