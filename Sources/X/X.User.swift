public import JSON
public import JSON_Macros

extension X {
    @Coded(nulls: .omitted)
    @frozen public struct User: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: ID
        public var username: String
        public var name: String?

        public init(id: ID, username: String, name: String?) {
            self.id = id
            self.username = username
            self.name = name
        }
    }
}
