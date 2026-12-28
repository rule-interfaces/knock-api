public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneSignalChannelDataPlayerIdsOnly: Hashable, Sendable, JSON.Coded {
        public var playerIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(playerIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.playerIds = playerIds
        }
    }
}
