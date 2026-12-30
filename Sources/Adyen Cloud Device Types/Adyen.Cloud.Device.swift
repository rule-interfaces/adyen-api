public import Adyen

extension Adyen.Cloud {
    public enum Device {}
}

extension Adyen.Cloud.Device {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Cloud.Device {
    public static var host: Adyen.Host { .device }
}
