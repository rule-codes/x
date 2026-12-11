public import JSON
public import JSON_Macros

extension X.Post {
    @Coded(nulls: .omitted)
    @frozen public struct Create: JSON.Coded, Hashable, Sendable {
        public var text: String
        public var media: Media?

        public init(text: String, media: Media?) {
            self.text = text
            self.media = media
        }
    }
}

extension X.Post.Create {
    public init(text: String, uploads: [X.Upload.ID]) {
        self.init(text: text, media: uploads.isEmpty ? nil : Media(ids: uploads))
    }
}
