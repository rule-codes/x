import Coder_Macros
public import JSON
public import JSON_Macros

extension X.Post {
    @Coded(nulls: .omitted)
    @frozen public struct Attachments: JSON.Coded, Hashable, Sendable {
        @Named("media_keys")
        @Absent([])
        public var keys: [X.Upload.Key]

        public init(keys: [X.Upload.Key]) {
            self.keys = keys
        }
    }
}
