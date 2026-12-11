public import JSON
public import JSON_Macros

extension X {
    @Coded(nulls: .omitted)
    @frozen public struct Post: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: ID
        public var text: String
        public var attachments: Attachments?

        public init(id: ID, text: String, attachments: Attachments?) {
            self.id = id
            self.text = text
            self.attachments = attachments
        }
    }
}

extension X.Post {
    public var address: IETF.RFC.`3986`.URI { IETF.RFC.`3986`.URI(unchecked: "https://x.com/i/status/" + id.description) }

    public var media: [X.Upload.Key] { attachments?.keys ?? [] }
}
