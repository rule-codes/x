public import JSON
public import JSON_Macros

extension X {
    @Coded
    @frozen public struct Data<Value: JSON.Coded & Hashable & Sendable>: JSON.Coded, Hashable, Sendable {
        public var data: Value

        public init(data: Value) {
            self.data = data
        }
    }
}
