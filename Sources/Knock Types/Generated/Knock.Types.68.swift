public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MsTeamsTokenConnection: Hashable, Sendable, JSON.Coded {
        public var knockTenantId: String?
        public var msTeamsChannelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var msTeamsTeamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var msTeamsTenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var msTeamsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            knockTenantId: String? = nil,
            msTeamsChannelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            msTeamsTeamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            msTeamsTenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            msTeamsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.knockTenantId = knockTenantId
            self.msTeamsChannelId = msTeamsChannelId
            self.msTeamsTeamId = msTeamsTeamId
            self.msTeamsTenantId = msTeamsTenantId
            self.msTeamsUserId = msTeamsUserId
        }
    }
}
