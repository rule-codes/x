public import Byte

extension X.Upload {
    @frozen public struct Part: Hashable, Sendable {
        public var segment: Cardinal
        public var media: [Byte]

        public init(segment: Cardinal, media: [Byte]) {
            self.segment = segment
            self.media = media
        }
    }
}
