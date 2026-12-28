public import JSON
public import JSON_Macros

extension Knock {
    public enum PreferenceSetWorkflowCategorySetting: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case preferenceSetWorkflowCategorySettingObject(Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject)
        case other(JSON)
    }
}

extension Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.ChannelTypes {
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

extension Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.Channels.PreferenceSetChannels {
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

extension Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.Channels {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    return .preferenceSetChannels(
                        try JSON.Dictionary(Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.Channels.PreferenceSetChannels.coder).parse(json: json)
                    )
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .preferenceSetChannels(let value):
                    try JSON.Dictionary(Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.Channels.PreferenceSetChannels.coder).json(value)

                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.Channels {
    public enum PreferenceSetChannels: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case preferenceSetChannelSetting(Knock.PreferenceSetChannelSetting)
        case other(JSON)
    }
}

extension Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject {
    public enum ChannelTypes: Hashable, Sendable, JSON.Coded {
        indirect case preferenceSetChannelTypes(Knock.PreferenceSetChannelTypes)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject {
    public enum Channels: Hashable, Sendable, JSON.Coded {
        indirect case preferenceSetChannels([String: Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.Channels.PreferenceSetChannels])
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.PreferenceSetWorkflowCategorySetting {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject {
                    return .preferenceSetWorkflowCategorySettingObject(try Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .preferenceSetWorkflowCategorySettingObject(let value): try Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.PreferenceSetWorkflowCategorySetting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferenceSetWorkflowCategorySettingObject: Hashable, Sendable, JSON.Coded {
        public var channelTypes: Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.ChannelTypes?
        public var channels: Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.Channels?
        public var conditions: [Knock.Condition]?

        public init(
            channelTypes: Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.ChannelTypes? = nil,
            channels: Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.Channels? = nil,
            conditions: [Knock.Condition]? = nil
        ) {
            self.channelTypes = channelTypes
            self.channels = channels
            self.conditions = conditions
        }
    }
}
