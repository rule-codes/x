import Coder_Macros
public import JSON
public import JSON_Macros

extension X {
    @Coded(nulls: .omitted)
    @frozen public struct Upload: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: ID
        @Named("media_key")
        public var key: Key?
        @Named("processing_info")
        public var processing: Processing?

        public init(id: ID, key: Key?, processing: Processing?) {
            self.id = id
            self.key = key
            self.processing = processing
        }
    }
}
