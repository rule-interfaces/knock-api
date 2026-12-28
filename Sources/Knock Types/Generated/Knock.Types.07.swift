public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferenceSetChannelTypes: Hashable, Sendable, JSON.Coded {
        public var chat: Knock.PreferenceSetChannelTypes.Chat?
        public var email: Knock.PreferenceSetChannelTypes.Email?
        public var http: Knock.PreferenceSetChannelTypes.Http?
        public var inAppFeed: Knock.PreferenceSetChannelTypes.InAppFeed?
        public var push: Knock.PreferenceSetChannelTypes.Push?
        public var sms: Knock.PreferenceSetChannelTypes.Sms?

        public init(
            chat: Knock.PreferenceSetChannelTypes.Chat? = nil,
            email: Knock.PreferenceSetChannelTypes.Email? = nil,
            http: Knock.PreferenceSetChannelTypes.Http? = nil,
            inAppFeed: Knock.PreferenceSetChannelTypes.InAppFeed? = nil,
            push: Knock.PreferenceSetChannelTypes.Push? = nil,
            sms: Knock.PreferenceSetChannelTypes.Sms? = nil
        ) {
            self.chat = chat
            self.email = email
            self.http = http
            self.inAppFeed = inAppFeed
            self.push = push
            self.sms = sms
        }
    }
}

extension Knock.PreferenceSetChannelTypes.Chat {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["conditions"]) { return .preferenceSetChannelTypeSetting(try Knock.PreferenceSetChannelTypeSetting.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .preferenceSetChannelTypeSetting(let value): try Knock.PreferenceSetChannelTypeSetting.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.PreferenceSetChannelTypes.Email {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["conditions"]) { return .preferenceSetChannelTypeSetting(try Knock.PreferenceSetChannelTypeSetting.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .preferenceSetChannelTypeSetting(let value): try Knock.PreferenceSetChannelTypeSetting.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.PreferenceSetChannelTypes.Http {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["conditions"]) { return .preferenceSetChannelTypeSetting(try Knock.PreferenceSetChannelTypeSetting.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .preferenceSetChannelTypeSetting(let value): try Knock.PreferenceSetChannelTypeSetting.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.PreferenceSetChannelTypes.InAppFeed {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["conditions"]) { return .preferenceSetChannelTypeSetting(try Knock.PreferenceSetChannelTypeSetting.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .preferenceSetChannelTypeSetting(let value): try Knock.PreferenceSetChannelTypeSetting.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.PreferenceSetChannelTypes.Push {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["conditions"]) { return .preferenceSetChannelTypeSetting(try Knock.PreferenceSetChannelTypeSetting.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .preferenceSetChannelTypeSetting(let value): try Knock.PreferenceSetChannelTypeSetting.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.PreferenceSetChannelTypes.Sms {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["conditions"]) { return .preferenceSetChannelTypeSetting(try Knock.PreferenceSetChannelTypeSetting.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .preferenceSetChannelTypeSetting(let value): try Knock.PreferenceSetChannelTypeSetting.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.PreferenceSetChannelTypes {
    public enum Chat: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case preferenceSetChannelTypeSetting(Knock.PreferenceSetChannelTypeSetting)
        case other(JSON)
    }
}

extension Knock.PreferenceSetChannelTypes {
    public enum Email: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case preferenceSetChannelTypeSetting(Knock.PreferenceSetChannelTypeSetting)
        case other(JSON)
    }
}

extension Knock.PreferenceSetChannelTypes {
    public enum Http: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case preferenceSetChannelTypeSetting(Knock.PreferenceSetChannelTypeSetting)
        case other(JSON)
    }
}

extension Knock.PreferenceSetChannelTypes {
    public enum InAppFeed: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case preferenceSetChannelTypeSetting(Knock.PreferenceSetChannelTypeSetting)
        case other(JSON)
    }
}

extension Knock.PreferenceSetChannelTypes {
    public enum Push: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case preferenceSetChannelTypeSetting(Knock.PreferenceSetChannelTypeSetting)
        case other(JSON)
    }
}

extension Knock.PreferenceSetChannelTypes {
    public enum Sms: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case preferenceSetChannelTypeSetting(Knock.PreferenceSetChannelTypeSetting)
        case other(JSON)
    }
}
