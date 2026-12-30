public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporaryServices: Hashable, Sendable, JSON.Coded {
        @Named("employeeName")
        public var employeeName: String?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("hourRate")
        public var hourRate: Int32?
        @Named("hoursWorked")
        public var hoursWorked: Int32?
        @Named("jobDescription")
        public var jobDescription: String?
        @Named("serviceRequestor")
        public var serviceRequestor: String?
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            employeeName: String? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            hourRate: Int32? = nil,
            hoursWorked: Int32? = nil,
            jobDescription: String? = nil,
            serviceRequestor: String? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.employeeName = employeeName
            self.endDate = endDate
            self.hourRate = hourRate
            self.hoursWorked = hoursWorked
            self.jobDescription = jobDescription
            self.serviceRequestor = serviceRequestor
            self.startDate = startDate
        }
    }
}
