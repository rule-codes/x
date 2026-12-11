import Coder_Macros
public import JSON
public import JSON_Macros

extension X.Upload {
    @Coded
    @frozen public struct Initialize: JSON.Coded, Hashable, Sendable {
        @Named("media_type")
        public var type: String
        @Named("total_bytes")
        public var size: Cardinal
        @Named("media_category")
        public var category: Category

        public init(type: String, size: Cardinal, category: Category) {
            self.type = type
            self.size = size
            self.category = category
        }
    }
}
