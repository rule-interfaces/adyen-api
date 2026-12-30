public import Adyen

extension Adyen.Terminal {
    public enum Management {}
}

extension Adyen.Terminal.Management {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Terminal.Management {
    public static var host: Adyen.Host { .terminalManagement }
}
