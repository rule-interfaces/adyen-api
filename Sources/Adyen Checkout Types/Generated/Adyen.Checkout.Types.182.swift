import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Healthcare: Hashable, Sendable, JSON.Coded {
        @Named("totalHealthcareValue")
        public var totalHealthcareValue: Int64
        @Named("dentalValue")
        public var dentalValue: Int64?
        @Named("otherMedicalValue")
        public var otherMedicalValue: Int64?
        @Named("prescriptionValue")
        public var prescriptionValue: Int64?
        @Named("visionPrescriptionValue")
        public var visionPrescriptionValue: Int64?

        public init(totalHealthcareValue: Int64, dentalValue: Int64? = nil, otherMedicalValue: Int64? = nil, prescriptionValue: Int64? = nil, visionPrescriptionValue: Int64? = nil) {
            self.totalHealthcareValue = totalHealthcareValue
            self.dentalValue = dentalValue
            self.otherMedicalValue = otherMedicalValue
            self.prescriptionValue = prescriptionValue
            self.visionPrescriptionValue = visionPrescriptionValue
        }
    }
}
