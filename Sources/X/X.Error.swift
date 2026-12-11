import Coder_Macros
public import JSON
public import JSON_Macros

extension X {
    @Coded(nulls: .omitted)
    @frozen public struct Error: JSON.Coded, Hashable, Sendable {
        public var title: String?
        public var detail: String?
        public var type: String?
        public var error: String?
        @Named("error_description")
        public var reason: String?
        @Absent([])
        public var errors: [Problem]

        public init(
            title: String? = nil,
            detail: String? = nil,
            type: String? = nil,
            error: String? = nil,
            reason: String? = nil,
            errors: [Problem] = []
        ) {
            self.title = title
            self.detail = detail
            self.type = type
            self.error = error
            self.reason = reason
            self.errors = errors
        }
    }
}
