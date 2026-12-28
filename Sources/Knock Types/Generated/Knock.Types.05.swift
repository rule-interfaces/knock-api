public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferenceSet: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var categories: Knock.PreferenceSet.Categories?
        public var channelTypes: Knock.PreferenceSet.ChannelTypes?
        public var channels: Knock.PreferenceSet.Channels?
        public var commercialSubscribed: Knock.PreferenceSet.CommercialSubscribed?
        public var workflows: Knock.PreferenceSet.Workflows?

        public init(
            id: String,
            categories: Knock.PreferenceSet.Categories? = nil,
            channelTypes: Knock.PreferenceSet.ChannelTypes? = nil,
            channels: Knock.PreferenceSet.Channels? = nil,
            commercialSubscribed: Knock.PreferenceSet.CommercialSubscribed? = nil,
            workflows: Knock.PreferenceSet.Workflows? = nil
        ) {
            self.id = id
            self.categories = categories
            self.channelTypes = channelTypes
            self.channels = channels
            self.commercialSubscribed = commercialSubscribed
            self.workflows = workflows
        }
    }
}

extension Knock.PreferenceSet.Categories {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .preferenceSetCategories(try JSON.Dictionary(Knock.PreferenceSetWorkflowCategorySetting.coder).parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .preferenceSetCategories(let value): try JSON.Dictionary(Knock.PreferenceSetWorkflowCategorySetting.coder).json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.PreferenceSet.ChannelTypes {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .preferenceSetChannelTypes(try Knock.PreferenceSetChannelTypes.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .preferenceSetChannelTypes(let value): try Knock.PreferenceSetChannelTypes.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.PreferenceSet.Channels.PreferenceSetChannels {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["conditions"]) { return .preferenceSetChannelSetting(try Knock.PreferenceSetChannelSetting.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .preferenceSetChannelSetting(let value): try Knock.PreferenceSetChannelSetting.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.PreferenceSet.Channels {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .preferenceSetChannels(try JSON.Dictionary(Knock.PreferenceSet.Channels.PreferenceSetChannels.coder).parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .preferenceSetChannels(let value): try JSON.Dictionary(Knock.PreferenceSet.Channels.PreferenceSetChannels.coder).json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.PreferenceSet.Channels {
    public enum PreferenceSetChannels: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case preferenceSetChannelSetting(Knock.PreferenceSetChannelSetting)
        case other(JSON)
    }
}

extension Knock.PreferenceSet.CommercialSubscribed {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["conditions"]) { return .preferenceSetCommercialSubscribedSetting(try Knock.PreferenceSetCommercialSubscribedSetting.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .preferenceSetCommercialSubscribedSetting(let value): try Knock.PreferenceSetCommercialSubscribedSetting.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.PreferenceSet.Workflows {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .preferenceSetWorkflows(try JSON.Dictionary(Knock.PreferenceSetWorkflowCategorySetting.coder).parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .preferenceSetWorkflows(let value): try JSON.Dictionary(Knock.PreferenceSetWorkflowCategorySetting.coder).json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.PreferenceSet {
    public enum Categories: Hashable, Sendable, JSON.Coded {
        indirect case preferenceSetCategories([String: Knock.PreferenceSetWorkflowCategorySetting])
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.PreferenceSet {
    public enum ChannelTypes: Hashable, Sendable, JSON.Coded {
        indirect case preferenceSetChannelTypes(Knock.PreferenceSetChannelTypes)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.PreferenceSet {
    public enum Channels: Hashable, Sendable, JSON.Coded {
        indirect case preferenceSetChannels([String: Knock.PreferenceSet.Channels.PreferenceSetChannels])
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.PreferenceSet {
    public enum CommercialSubscribed: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case preferenceSetCommercialSubscribedSetting(Knock.PreferenceSetCommercialSubscribedSetting)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.PreferenceSet {
    public enum Workflows: Hashable, Sendable, JSON.Coded {
        indirect case preferenceSetWorkflows([String: Knock.PreferenceSetWorkflowCategorySetting])
        indirect case any(JSON)
        case other(JSON)
    }
}
