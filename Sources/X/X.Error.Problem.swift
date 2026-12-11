public import JSON
public import JSON_Macros

extension X.Error {
    @Coded(nulls: .omitted)
    @frozen public struct Problem: JSON.Coded, Hashable, Sendable {
        public var title: String?
        public var detail: String?
        public var message: String?

        public init(title: String?, detail: String?, message: String?) {
            self.title = title
            self.detail = detail
            self.message = message
        }
    }
}
