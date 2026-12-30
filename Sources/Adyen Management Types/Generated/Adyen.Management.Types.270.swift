public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstalledAPKs: Hashable, Sendable, JSON.Coded {
        @Named("confirmationDate")
        public var confirmationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("packageName")
        public var packageName: String?
        @Named("versionName")
        public var versionName: String?

        public init(confirmationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, packageName: String? = nil, versionName: String? = nil) {
            self.confirmationDate = confirmationDate
            self.packageName = packageName
            self.versionName = versionName
        }
    }
}
