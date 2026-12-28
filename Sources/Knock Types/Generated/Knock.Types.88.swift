public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageInAppFeedButtonSetBlock: Hashable, Sendable, JSON.Coded {
        public var buttons: [Knock.MessageInAppFeedButtonSetBlock.Buttons]
        public var name: String
        public let type: Knock.MessageInAppFeedButtonSetBlock.TypeValue

        public init(buttons: [Knock.MessageInAppFeedButtonSetBlock.Buttons], name: String) {
            self.buttons = buttons
            self.name = name
            self.type = .buttonSet
        }

        private init(buttons: [Knock.MessageInAppFeedButtonSetBlock.Buttons], name: String, type: Knock.MessageInAppFeedButtonSetBlock.TypeValue) {
            self.buttons = buttons
            self.name = name
            self.type = type
        }
    }
}

extension Knock.MessageInAppFeedButtonSetBlock.TypeValue {
    public var description: String { rawValue }
}

extension Knock.MessageInAppFeedButtonSetBlock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Buttons: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var label: String
        public var name: String

        public init(action: String, label: String, name: String) {
            self.action = action
            self.label = label
            self.name = name
        }
    }
}

extension Knock.MessageInAppFeedButtonSetBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case buttonSet = "button_set"
    }
}
