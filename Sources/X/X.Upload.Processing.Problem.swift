public import JSON
public import JSON_Macros

extension X.Upload.Processing {
    @Coded(nulls: .omitted)
    @frozen public struct Problem: JSON.Coded, Hashable, Sendable {
        public var code: Code?
        public var name: String?
        public var message: String?

        public init(code: Code?, name: String?, message: String?) {
            self.code = code
            self.name = name
            self.message = message
        }
    }
}
