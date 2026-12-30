public import Adyen

extension Adyen.Document {
    public enum Collector {}
}

extension Adyen.Document.Collector {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Document.Collector {
    public static var host: Adyen.Host { .documentCollector }
}
