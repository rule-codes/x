import Coder_Macros
public import JSON
public import JSON_Macros

extension X.Post.Create {
    @Coded
    @frozen public struct Media: JSON.Coded, Hashable, Sendable {
        @Named("media_ids")
        public var ids: [X.Upload.ID]

        public init(ids: [X.Upload.ID]) {
            self.ids = ids
        }
    }
}
