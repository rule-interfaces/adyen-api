public import Adyen_Management_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenManagementContracts1.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CampaignManagement: CampaignManagement.Interface, Sendable {
        public protocol Interface {
            var accountHolders: AdyenManagementContracts1.Companies.CampaignManagement.AccountHolders { get }
            var status: AdyenManagementContracts1.Companies.CampaignManagement.Status { get }
            func create(companyId: String, _ request: AdyenManagementContracts1.Companies.CampaignManagement.Request.Create) async throws(Adyen.Management.Failure) -> Adyen.Management.DonationCampaign
            func update(
                companyId: String,
                donationCampaignId: String,
                _ request: AdyenManagementContracts1.Companies.CampaignManagement.Request.Update
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.DonationCampaign
            func delete(companyId: String, donationCampaignId: String) async throws(Adyen.Management.Failure)
        }
    }
}

extension AdyenManagementContracts1.Companies.CampaignManagement: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.CampaignManagement.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "campaignManagement"
        HTTP.Body.json(AdyenManagementContracts1.Companies.CampaignManagement.Request.Create.self)
    }
}

extension AdyenManagementContracts1.Companies.CampaignManagement.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/companies"
        \.companyId
        "campaignManagement"
        \.donationCampaignId
        HTTP.Body.json(AdyenManagementContracts1.Companies.CampaignManagement.Request.Update.self)
    }
}

extension AdyenManagementContracts1.Companies.CampaignManagement.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/companies"
        \.companyId
        "campaignManagement"
        \.donationCampaignId
    }
}

extension AdyenManagementContracts1.Companies.CampaignManagement {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.CampaignManagement.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("nonprofitCauseId")
        public var nonprofitCauseId: String
        @Named("accountHolderIds")
        public var accountHolderIds: [String]?
        @Named("inPerson")
        public var inPerson: Adyen.Management.InPersonDonationSettings?
        public var online: Adyen.Management.OnlineDonationSettings?

        public init(
            name: String,
            nonprofitCauseId: String,
            accountHolderIds: [String]? = nil,
            inPerson: Adyen.Management.InPersonDonationSettings? = nil,
            online: Adyen.Management.OnlineDonationSettings? = nil
        ) {
            self.name = name
            self.nonprofitCauseId = nonprofitCauseId
            self.accountHolderIds = accountHolderIds
            self.inPerson = inPerson
            self.online = online
        }
    }
}

extension AdyenManagementContracts1.Companies.CampaignManagement.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderIds")
        public var accountHolderIds: [String]?
        @Named("inPerson")
        public var inPerson: Adyen.Management.InPersonDonationSettingsUpdate?
        public var name: String?
        public var online: Adyen.Management.OnlineDonationSettingsUpdate?

        public init(
            accountHolderIds: [String]? = nil,
            inPerson: Adyen.Management.InPersonDonationSettingsUpdate? = nil,
            name: String? = nil,
            online: Adyen.Management.OnlineDonationSettingsUpdate? = nil
        ) {
            self.accountHolderIds = accountHolderIds
            self.inPerson = inPerson
            self.name = name
            self.online = online
        }
    }
}
