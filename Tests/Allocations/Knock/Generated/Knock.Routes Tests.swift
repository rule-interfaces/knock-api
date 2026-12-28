#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Knock
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KnockContracts.API.V1.Users.Guides.Messages.Interacted.MarkUserIdRequest.route", expected: 3) {
                Benchmark.consume(KnockContracts.API.V1.Users.Guides.Messages.Interacted.MarkUserIdRequest.route)
            }
            Self.record("KnockContracts.API.V1.Users.Guides.Messages.Interacted.MarkUserIdMessageId.route", expected: 4) {
                Benchmark.consume(KnockContracts.API.V1.Users.Guides.Messages.Interacted.MarkUserIdMessageId.route)
            }
            Self.record("KnockContracts.API.V1.Users.Guides.Messages.Archived.MarkUserIdRequest.route", expected: 3) {
                Benchmark.consume(KnockContracts.API.V1.Users.Guides.Messages.Archived.MarkUserIdRequest.route)
            }
            Self.record("KnockContracts.API.V1.Users.Guides.Messages.Archived.Delete.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Users.Guides.Messages.Archived.Delete.route) }
            Self.record("KnockContracts.API.V1.Users.Guides.Messages.Archived.MarkUserIdMessageId.route", expected: 4) {
                Benchmark.consume(KnockContracts.API.V1.Users.Guides.Messages.Archived.MarkUserIdMessageId.route)
            }
            Self.record("KnockContracts.API.V1.Users.Guides.Messages.Seen.MarkUserIdRequest.route", expected: 3) {
                Benchmark.consume(KnockContracts.API.V1.Users.Guides.Messages.Seen.MarkUserIdRequest.route)
            }
            Self.record("KnockContracts.API.V1.Users.Guides.Messages.Seen.MarkUserIdMessageId.route", expected: 4) {
                Benchmark.consume(KnockContracts.API.V1.Users.Guides.Messages.Seen.MarkUserIdMessageId.route)
            }
            Self.record("KnockContracts.API.V1.Users.Guides.Engagements.Reset.Run.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Users.Guides.Engagements.Reset.Run.route) }
            Self.record("KnockContracts.API.V1.Users.Guides.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Users.Guides.List.route) }
            Self.record("KnockContracts.API.V1.Users.Subscriptions.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Users.Subscriptions.List.route) }
            Self.record("KnockContracts.API.V1.Users.Preferences.ChannelTypes.UpdateUserIdId.route", expected: 4) {
                Benchmark.consume(KnockContracts.API.V1.Users.Preferences.ChannelTypes.UpdateUserIdId.route)
            }
            Self.record("KnockContracts.API.V1.Users.Preferences.ChannelTypes.UpdateUserIdIdType.route", expected: 4) {
                Benchmark.consume(KnockContracts.API.V1.Users.Preferences.ChannelTypes.UpdateUserIdIdType.route)
            }
            Self.record("KnockContracts.API.V1.Users.Preferences.Workflows.UpdateUserIdId.route", expected: 4) {
                Benchmark.consume(KnockContracts.API.V1.Users.Preferences.Workflows.UpdateUserIdId.route)
            }
            Self.record("KnockContracts.API.V1.Users.Preferences.Workflows.UpdateUserIdIdKey.route", expected: 4) {
                Benchmark.consume(KnockContracts.API.V1.Users.Preferences.Workflows.UpdateUserIdIdKey.route)
            }
            Self.record("KnockContracts.API.V1.Users.Preferences.Categories.UpdateUserIdIdKey.route", expected: 4) {
                Benchmark.consume(KnockContracts.API.V1.Users.Preferences.Categories.UpdateUserIdIdKey.route)
            }
            Self.record("KnockContracts.API.V1.Users.Preferences.Categories.UpdateUserIdId.route", expected: 4) {
                Benchmark.consume(KnockContracts.API.V1.Users.Preferences.Categories.UpdateUserIdId.route)
            }
            Self.record("KnockContracts.API.V1.Users.Preferences.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Users.Preferences.List.route) }
            Self.record("KnockContracts.API.V1.Users.Preferences.Get.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Users.Preferences.Get.route) }
            Self.record("KnockContracts.API.V1.Users.Preferences.Update.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Users.Preferences.Update.route) }
            Self.record("KnockContracts.API.V1.Users.Preferences.Delete.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Users.Preferences.Delete.route) }
            Self.record("KnockContracts.API.V1.Users.Messages.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Users.Messages.List.route) }
            Self.record("KnockContracts.API.V1.Users.Schedules.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Users.Schedules.List.route) }
            Self.record("KnockContracts.API.V1.Users.Feeds.Settings.Get.route", expected: 4) { Benchmark.consume(KnockContracts.API.V1.Users.Feeds.Settings.Get.route) }
            Self.record("KnockContracts.API.V1.Users.Feeds.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Users.Feeds.List.route) }
            Self.record("KnockContracts.API.V1.Users.Bulk.Delete.Run.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Users.Bulk.Delete.Run.route) }
            Self.record("KnockContracts.API.V1.Users.Bulk.Identify.Run.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Users.Bulk.Identify.Run.route) }
            Self.record("KnockContracts.API.V1.Users.Bulk.Preferences.Set.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Users.Bulk.Preferences.Set.route) }
            Self.record("KnockContracts.API.V1.Users.PreferenceCenter.Config.Get.route", expected: 4) { Benchmark.consume(KnockContracts.API.V1.Users.PreferenceCenter.Config.Get.route) }
            Self.record("KnockContracts.API.V1.Users.PreferenceCenter.SignedUrl.Create.route", expected: 4) { Benchmark.consume(KnockContracts.API.V1.Users.PreferenceCenter.SignedUrl.Create.route) }
            Self.record("KnockContracts.API.V1.Users.ChannelData.Get.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Users.ChannelData.Get.route) }
            Self.record("KnockContracts.API.V1.Users.ChannelData.Set.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Users.ChannelData.Set.route) }
            Self.record("KnockContracts.API.V1.Users.ChannelData.Unset.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Users.ChannelData.Unset.route) }
            Self.record("KnockContracts.API.V1.Users.Merge.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Users.Merge.route) }
            Self.record("KnockContracts.API.V1.Users.List.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Users.List.route) }
            Self.record("KnockContracts.API.V1.Users.Get.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Users.Get.route) }
            Self.record("KnockContracts.API.V1.Users.Identify.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Users.Identify.route) }
            Self.record("KnockContracts.API.V1.Users.Delete.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Users.Delete.route) }
            Self.record("KnockContracts.API.V1.Integrations.Census.CustomDestination.Create.route", expected: 3) {
                Benchmark.consume(KnockContracts.API.V1.Integrations.Census.CustomDestination.Create.route)
            }
            Self.record("KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination.Create.route", expected: 3) {
                Benchmark.consume(KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination.Create.route)
            }
            Self.record("KnockContracts.API.V1.Workflows.Cancel.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Workflows.Cancel.route) }
            Self.record("KnockContracts.API.V1.Workflows.Trigger.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Workflows.Trigger.route) }
            Self.record("KnockContracts.API.V1.Objects.Preferences.Categories.UpdateCollectionObjectIdId.route", expected: 4) {
                Benchmark.consume(KnockContracts.API.V1.Objects.Preferences.Categories.UpdateCollectionObjectIdId.route)
            }
            Self.record("KnockContracts.API.V1.Objects.Preferences.Categories.UpdateCollectionObjectIdIdKey.route", expected: 4) {
                Benchmark.consume(KnockContracts.API.V1.Objects.Preferences.Categories.UpdateCollectionObjectIdIdKey.route)
            }
            Self.record("KnockContracts.API.V1.Objects.Preferences.Workflows.UpdateCollectionObjectIdId.route", expected: 4) {
                Benchmark.consume(KnockContracts.API.V1.Objects.Preferences.Workflows.UpdateCollectionObjectIdId.route)
            }
            Self.record("KnockContracts.API.V1.Objects.Preferences.Workflows.UpdateCollectionObjectIdIdKey.route", expected: 4) {
                Benchmark.consume(KnockContracts.API.V1.Objects.Preferences.Workflows.UpdateCollectionObjectIdIdKey.route)
            }
            Self.record("KnockContracts.API.V1.Objects.Preferences.ChannelTypes.UpdateCollectionObjectIdIdType.route", expected: 4) {
                Benchmark.consume(KnockContracts.API.V1.Objects.Preferences.ChannelTypes.UpdateCollectionObjectIdIdType.route)
            }
            Self.record("KnockContracts.API.V1.Objects.Preferences.ChannelTypes.UpdateCollectionObjectIdId.route", expected: 4) {
                Benchmark.consume(KnockContracts.API.V1.Objects.Preferences.ChannelTypes.UpdateCollectionObjectIdId.route)
            }
            Self.record("KnockContracts.API.V1.Objects.Preferences.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.Preferences.List.route) }
            Self.record("KnockContracts.API.V1.Objects.Preferences.Get.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.Preferences.Get.route) }
            Self.record("KnockContracts.API.V1.Objects.Preferences.Update.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.Preferences.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("KnockContracts.API.V1.Objects.Preferences.Delete.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.Preferences.Delete.route) }
            Self.record("KnockContracts.API.V1.Objects.Bulk.Delete.Run.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.Bulk.Delete.Run.route) }
            Self.record("KnockContracts.API.V1.Objects.Bulk.Subscriptions.Delete.Run.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.Bulk.Subscriptions.Delete.Run.route) }
            Self.record("KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add.Run.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add.Run.route) }
            Self.record("KnockContracts.API.V1.Objects.Bulk.Set.Run.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.Bulk.Set.Run.route) }
            Self.record("KnockContracts.API.V1.Objects.Subscriptions.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.Subscriptions.List.route) }
            Self.record("KnockContracts.API.V1.Objects.Subscriptions.Add.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.Subscriptions.Add.route) }
            Self.record("KnockContracts.API.V1.Objects.Subscriptions.Delete.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.Subscriptions.Delete.route) }
            Self.record("KnockContracts.API.V1.Objects.ChannelData.Get.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.ChannelData.Get.route) }
            Self.record("KnockContracts.API.V1.Objects.ChannelData.Set.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.ChannelData.Set.route) }
            Self.record("KnockContracts.API.V1.Objects.ChannelData.Unset.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.ChannelData.Unset.route) }
            Self.record("KnockContracts.API.V1.Objects.Messages.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.Messages.List.route) }
            Self.record("KnockContracts.API.V1.Objects.Schedules.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Objects.Schedules.List.route) }
            Self.record("KnockContracts.API.V1.Objects.List.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Objects.List.route) }
            Self.record("KnockContracts.API.V1.Objects.Get.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Objects.Get.route) }
            Self.record("KnockContracts.API.V1.Objects.Set.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Objects.Set.route) }
            Self.record("KnockContracts.API.V1.Objects.Delete.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Objects.Delete.route) }
            Self.record("KnockContracts.API.V1.Messages.Interacted.Mark.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Messages.Interacted.Mark.route) }
            Self.record("KnockContracts.API.V1.Messages.Events.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Messages.Events.List.route) }
            Self.record("KnockContracts.API.V1.Messages.Content.Get.route", expected: 4) { Benchmark.consume(KnockContracts.API.V1.Messages.Content.Get.route) }
            Self.record("KnockContracts.API.V1.Messages.Activities.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Messages.Activities.List.route) }
            Self.record("KnockContracts.API.V1.Messages.Batch.Archived.Mark.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Messages.Batch.Archived.Mark.route) }
            Self.record("KnockContracts.API.V1.Messages.Batch.Unarchived.Mark.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Messages.Batch.Unarchived.Mark.route) }
            Self.record("KnockContracts.API.V1.Messages.Batch.Interacted.Mark.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Messages.Batch.Interacted.Mark.route) }
            Self.record("KnockContracts.API.V1.Messages.Batch.Unseen.Mark.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Messages.Batch.Unseen.Mark.route) }
            Self.record("KnockContracts.API.V1.Messages.Batch.Unread.Mark.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Messages.Batch.Unread.Mark.route) }
            Self.record("KnockContracts.API.V1.Messages.Batch.Seen.Mark.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Messages.Batch.Seen.Mark.route) }
            Self.record("KnockContracts.API.V1.Messages.Batch.Read.Mark.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Messages.Batch.Read.Mark.route) }
            Self.record("KnockContracts.API.V1.Messages.Batch.Content.List.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Messages.Batch.Content.List.route) }
            Self.record("KnockContracts.API.V1.Messages.Seen.Mark.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Messages.Seen.Mark.route) }
            Self.record("KnockContracts.API.V1.Messages.Seen.Delete.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Messages.Seen.Delete.route) }
            Self.record("KnockContracts.API.V1.Messages.Archived.Mark.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Messages.Archived.Mark.route) }
            Self.record("KnockContracts.API.V1.Messages.Archived.Delete.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Messages.Archived.Delete.route) }
            Self.record("KnockContracts.API.V1.Messages.Unread.Delete.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Messages.Unread.Delete.route) }
            Self.record("KnockContracts.API.V1.Messages.Unseen.Delete.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Messages.Unseen.Delete.route) }
            Self.record("KnockContracts.API.V1.Messages.Read.Mark.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Messages.Read.Mark.route) }
            Self.record("KnockContracts.API.V1.Messages.Read.Delete.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Messages.Read.Delete.route) }
            Self.record("KnockContracts.API.V1.Messages.DeliveryLogs.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Messages.DeliveryLogs.List.route) }
            Self.record("KnockContracts.API.V1.Messages.Unarchived.Delete.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Messages.Unarchived.Delete.route) }
            Self.record("KnockContracts.API.V1.Messages.List.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Messages.List.route) }
            Self.record("KnockContracts.API.V1.Messages.Get.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Messages.Get.route) }
            Self.record("KnockContracts.API.V1.Providers.MsTeams.Channels.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Providers.MsTeams.Channels.List.route) }
            Self.record("KnockContracts.API.V1.Providers.MsTeams.AuthCheck.Get.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Providers.MsTeams.AuthCheck.Get.route) }
            Self.record("KnockContracts.API.V1.Providers.MsTeams.RevokeAccess.Run.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Providers.MsTeams.RevokeAccess.Run.route) }
            Self.record("KnockContracts.API.V1.Providers.MsTeams.Teams.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Providers.MsTeams.Teams.List.route) }
            Self.record("KnockContracts.API.V1.Providers.Slack.RevokeAccess.Run.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Providers.Slack.RevokeAccess.Run.route) }
            Self.record("KnockContracts.API.V1.Providers.Slack.AuthCheck.Get.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Providers.Slack.AuthCheck.Get.route) }
            Self.record("KnockContracts.API.V1.Providers.Slack.Channels.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Providers.Slack.Channels.List.route) }
            Self.record("KnockContracts.API.V1.Tenants.Bulk.Set.Run.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Tenants.Bulk.Set.Run.route) }
            Self.record("KnockContracts.API.V1.Tenants.Bulk.Delete.Run.route", expected: 4) { Benchmark.consume(KnockContracts.API.V1.Tenants.Bulk.Delete.Run.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("KnockContracts.API.V1.Tenants.List.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Tenants.List.route) }
            Self.record("KnockContracts.API.V1.Tenants.Get.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Tenants.Get.route) }
            Self.record("KnockContracts.API.V1.Tenants.Set.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Tenants.Set.route) }
            Self.record("KnockContracts.API.V1.Tenants.Delete.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Tenants.Delete.route) }
            Self.record("KnockContracts.API.V1.Notify.Cancel.Run.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Notify.Cancel.Run.route) }
            Self.record("KnockContracts.API.V1.Notify.Create.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Notify.Create.route) }
            Self.record("KnockContracts.API.V1.WorkflowRecipientRuns.Get.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.WorkflowRecipientRuns.Get.route) }
            Self.record("KnockContracts.API.V1.WorkflowRecipientRuns.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.WorkflowRecipientRuns.List.route) }
            Self.record("KnockContracts.API.V1.Audiences.Members.List.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Audiences.Members.List.route) }
            Self.record("KnockContracts.API.V1.Audiences.Members.Add.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Audiences.Members.Add.route) }
            Self.record("KnockContracts.API.V1.Audiences.Members.Remove.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Audiences.Members.Remove.route) }
            Self.record("KnockContracts.API.V1.Schedules.Bulk.Create.Run.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Schedules.Bulk.Create.Run.route) }
            Self.record("KnockContracts.API.V1.Schedules.List.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Schedules.List.route) }
            Self.record("KnockContracts.API.V1.Schedules.Create.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Schedules.Create.route) }
            Self.record("KnockContracts.API.V1.Schedules.Update.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Schedules.Update.route) }
            Self.record("KnockContracts.API.V1.Schedules.Delete.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.Schedules.Delete.route) }
            Self.record("KnockContracts.API.V1.Channels.Messages.Bulk.Update.route", expected: 3) { Benchmark.consume(KnockContracts.API.V1.Channels.Messages.Bulk.Update.route) }
            Self.record("KnockContracts.API.V1.BulkOperations.Get.route", expected: 2) { Benchmark.consume(KnockContracts.API.V1.BulkOperations.Get.route) }
        }
    }
#endif
