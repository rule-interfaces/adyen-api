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

extension AdyenManagementContracts1.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AndroidCertificates: AndroidCertificates.Interface, Sendable {
        public protocol Interface {
            func list(
                companyId: String,
                _ query: AdyenManagementContracts1.Companies.AndroidCertificates.Request.ListQuery
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.AndroidCertificatesResponse
            func create(companyId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.UploadAndroidCertificateResponse
        }
    }
}

extension AdyenManagementContracts1.Companies.AndroidCertificates: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.AndroidCertificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "androidCertificates"
        HTTP.Query.form(AdyenManagementContracts1.Companies.AndroidCertificates.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts1.Companies.AndroidCertificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "androidCertificates"
    }
}

extension AdyenManagementContracts1.Companies.AndroidCertificates {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.AndroidCertificates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageNumber")
        public var pageNumber: Int32?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("certificateName")
        public var certificateName: String?

        public init(pageNumber: Int32? = nil, pageSize: Int32? = nil, certificateName: String? = nil) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.certificateName = certificateName
        }
    }
}
