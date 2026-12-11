import Coder_Macros
public import JSON
public import JSON_Macros

extension X {
    @Coded(nulls: .omitted)
    @frozen public struct List<Item: JSON.Coded & Hashable & Sendable>: JSON.Coded, Hashable, Sendable {
        @Absent([])
        public var data: [Item]
        public var meta: Meta?

        public init(data: [Item], meta: Meta?) {
            self.data = data
            self.meta = meta
        }
    }
}
