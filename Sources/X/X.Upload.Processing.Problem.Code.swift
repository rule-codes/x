public import JSON

extension X.Upload.Processing.Problem {
    @frozen public struct Code: RawRepresentable, Hashable, Sendable {
        public let rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension X.Upload.Processing.Problem.Code: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        self.init(rawValue: value)
    }
}

extension X.Upload.Processing.Problem.Code: JSON.Coded {}
