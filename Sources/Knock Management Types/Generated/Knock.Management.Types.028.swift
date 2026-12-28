public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuideGroupRequest: Hashable, Sendable, JSON.Coded {
        public var displayInterval: Knock.Management.GuideGroupRequest.DisplayInterval?
        public var displaySequence: Knock.Management.GuideGroupDisplaySequence?
        public var previewUrl: String?

        public init(displayInterval: Knock.Management.GuideGroupRequest.DisplayInterval? = nil, displaySequence: Knock.Management.GuideGroupDisplaySequence? = nil, previewUrl: String? = nil) {
            self.displayInterval = displayInterval
            self.displaySequence = displaySequence
            self.previewUrl = previewUrl
        }
    }
}

extension Knock.Management.GuideGroupRequest.DisplayInterval {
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

extension Knock.Management.GuideGroupRequest {
    public enum DisplayInterval: Hashable, Sendable, JSON.Coded {
        indirect case guideGroupDisplayInterval(Knock.Management.GuideGroupDisplayInterval)
        indirect case any(JSON)
        case other(JSON)
    }
}
