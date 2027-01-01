public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake)
    public struct GuideGroup: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var displayInterval: Knock.Management.GuideGroup.DisplayInterval
        public var displaySequence: Knock.Management.GuideGroupDisplaySequence
        public var key: String
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var previewUrl: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            displayInterval: Knock.Management.GuideGroup.DisplayInterval,
            displaySequence: Knock.Management.GuideGroupDisplaySequence,
            key: String,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            previewUrl: String? = nil
        ) {
            self.createdAt = createdAt
            self.displayInterval = displayInterval
            self.displaySequence = displaySequence
            self.key = key
            self.name = name
            self.updatedAt = updatedAt
            self.previewUrl = previewUrl
        }
    }
}

extension Knock.Management.GuideGroup.DisplayInterval {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["unit", "value"]) { return .guideGroupDisplayInterval(try Knock.Management.GuideGroupDisplayInterval.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .guideGroupDisplayInterval(let value): try Knock.Management.GuideGroupDisplayInterval.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.GuideGroup {
    public enum DisplayInterval: Hashable, Sendable, JSON.Coded {
        indirect case guideGroupDisplayInterval(Knock.Management.GuideGroupDisplayInterval)
        indirect case any(JSON)
        case other(JSON)
    }
}
