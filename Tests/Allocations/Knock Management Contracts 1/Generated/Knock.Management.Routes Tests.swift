#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Knock_Management_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KnockManagementContracts1.V1.Broadcasts.Analytics.Get.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Broadcasts.Analytics.Get.route) }
            Self.record("KnockManagementContracts1.V1.Broadcasts.Unarchive.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Broadcasts.Unarchive.Run.route) }
            Self.record("KnockManagementContracts1.V1.Broadcasts.Cancel.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Broadcasts.Cancel.Run.route) }
            Self.record("KnockManagementContracts1.V1.Broadcasts.Run.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Broadcasts.Run.Run.route) }
            Self.record("KnockManagementContracts1.V1.Broadcasts.Send.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Broadcasts.Send.Run.route) }
            Self.record("KnockManagementContracts1.V1.Broadcasts.Validate.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Broadcasts.Validate.Run.route) }
            Self.record("KnockManagementContracts1.V1.Broadcasts.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Broadcasts.Get.route) }
            Self.record("KnockManagementContracts1.V1.Broadcasts.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Broadcasts.Upsert.route) }
            Self.record("KnockManagementContracts1.V1.Broadcasts.Archive.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Broadcasts.Archive.route) }
            Self.record("KnockManagementContracts1.V1.Broadcasts.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Broadcasts.List.route) }
            Self.record("KnockManagementContracts1.V1.Variables.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Variables.Get.route) }
            Self.record("KnockManagementContracts1.V1.Variables.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Variables.Upsert.route) }
            Self.record("KnockManagementContracts1.V1.Variables.Delete.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Variables.Delete.route) }
            Self.record("KnockManagementContracts1.V1.Variables.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Variables.List.route) }
            Self.record("KnockManagementContracts1.V1.Goals.Validate.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Goals.Validate.Run.route) }
            Self.record("KnockManagementContracts1.V1.Goals.Attachments.Attach.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Goals.Attachments.Attach.route) }
            Self.record("KnockManagementContracts1.V1.Goals.Attachments.Detach.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Goals.Attachments.Detach.route) }
            Self.record("KnockManagementContracts1.V1.Goals.Attachments.List.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Goals.Attachments.List.route) }
            Self.record("KnockManagementContracts1.V1.Goals.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Goals.List.route) }
            Self.record("KnockManagementContracts1.V1.Goals.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Goals.Get.route) }
            Self.record("KnockManagementContracts1.V1.Goals.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Goals.Upsert.route) }
            Self.record("KnockManagementContracts1.V1.Goals.Archive.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Goals.Archive.route) }
            Self.record("KnockManagementContracts1.V1.Goals.Clone.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Goals.Clone.route) }
            Self.record("KnockManagementContracts1.V1.Workflows.Validate.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Workflows.Validate.Run.route) }
            Self.record("KnockManagementContracts1.V1.Workflows.Unarchive.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Workflows.Unarchive.Run.route) }
            Self.record("KnockManagementContracts1.V1.Workflows.Steps.PreviewTemplate.route", expected: 4) { Benchmark.consume(KnockManagementContracts1.V1.Workflows.Steps.PreviewTemplate.route) }
            Self.record("KnockManagementContracts1.V1.Workflows.Discard.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Workflows.Discard.Run.route) }
            Self.record("KnockManagementContracts1.V1.Workflows.Run.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Workflows.Run.Run.route) }
            Self.record("KnockManagementContracts1.V1.Workflows.Activate.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Workflows.Activate.Run.route) }
            Self.record("KnockManagementContracts1.V1.Workflows.Analytics.Get.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Workflows.Analytics.Get.route) }
            Self.record("KnockManagementContracts1.V1.Workflows.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Workflows.Get.route) }
            Self.record("KnockManagementContracts1.V1.Workflows.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Workflows.Upsert.route) }
            Self.record("KnockManagementContracts1.V1.Workflows.Archive.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Workflows.Archive.route) }
            Self.record("KnockManagementContracts1.V1.Workflows.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Workflows.List.route) }
            Self.record("KnockManagementContracts1.V1.Commits.Promote.Query.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Commits.Promote.Query.route) }
            Self.record("KnockManagementContracts1.V1.Commits.Promote.Id.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Commits.Promote.Id.route) }
            Self.record("KnockManagementContracts1.V1.Commits.Revert.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Commits.Revert.Run.route) }
            Self.record("KnockManagementContracts1.V1.Commits.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Commits.Get.route) }
            Self.record("KnockManagementContracts1.V1.Commits.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Commits.List.route) }
            Self.record("KnockManagementContracts1.V1.Commits.Commit.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Commits.Commit.route) }
            Self.record("KnockManagementContracts1.V1.Sources.Status.Get.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Sources.Status.Get.route) }
            Self.record("KnockManagementContracts1.V1.Sources.Events.List.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Sources.Events.List.route) }
            Self.record("KnockManagementContracts1.V1.Sources.Logs.List.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Sources.Logs.List.route) }
            Self.record("KnockManagementContracts1.V1.Sources.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Sources.List.route) }
            Self.record("KnockManagementContracts1.V1.Sources.Rehearse.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Sources.Rehearse.route) }
            Self.record("KnockManagementContracts1.V1.Sources.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Sources.Get.route) }
            Self.record("KnockManagementContracts1.V1.Sources.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Sources.Upsert.route) }
            Self.record("KnockManagementContracts1.V1.Sources.Delete.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Sources.Delete.route) }
            Self.record("KnockManagementContracts1.V1.Partials.Validate.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Partials.Validate.Run.route) }
            Self.record("KnockManagementContracts1.V1.Partials.Discard.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Partials.Discard.Run.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("KnockManagementContracts1.V1.Partials.Unarchive.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Partials.Unarchive.Run.route) }
            Self.record("KnockManagementContracts1.V1.Partials.Preview.Run.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Partials.Preview.Run.route) }
            Self.record("KnockManagementContracts1.V1.Partials.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Partials.Get.route) }
            Self.record("KnockManagementContracts1.V1.Partials.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Partials.Upsert.route) }
            Self.record("KnockManagementContracts1.V1.Partials.Archive.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Partials.Archive.route) }
            Self.record("KnockManagementContracts1.V1.Partials.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Partials.List.route) }
            Self.record("KnockManagementContracts1.V1.ChannelProviders.List.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.ChannelProviders.List.route) }
            Self.record("KnockManagementContracts1.V1.ChannelProviders.Get.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.ChannelProviders.Get.route) }
            Self.record("KnockManagementContracts1.V1.Whoami.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Whoami.Get.route) }
            Self.record("KnockManagementContracts1.V1.GuideGroups.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.GuideGroups.List.route) }
            Self.record("KnockManagementContracts1.V1.GuideGroups.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.GuideGroups.Get.route) }
            Self.record("KnockManagementContracts1.V1.GuideGroups.Update.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.GuideGroups.Update.route) }
            Self.record("KnockManagementContracts1.V1.EmailLayouts.Preview.Run.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.EmailLayouts.Preview.Run.route) }
            Self.record("KnockManagementContracts1.V1.EmailLayouts.Discard.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.EmailLayouts.Discard.Run.route) }
            Self.record("KnockManagementContracts1.V1.EmailLayouts.Default.Set.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.EmailLayouts.Default.Set.route) }
            Self.record("KnockManagementContracts1.V1.EmailLayouts.Unarchive.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.EmailLayouts.Unarchive.Run.route) }
            Self.record("KnockManagementContracts1.V1.EmailLayouts.Validate.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.EmailLayouts.Validate.Run.route) }
            Self.record("KnockManagementContracts1.V1.EmailLayouts.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.EmailLayouts.Get.route) }
            Self.record("KnockManagementContracts1.V1.EmailLayouts.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.EmailLayouts.Upsert.route) }
            Self.record("KnockManagementContracts1.V1.EmailLayouts.Archive.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.EmailLayouts.Archive.route) }
            Self.record("KnockManagementContracts1.V1.EmailLayouts.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.EmailLayouts.List.route) }
            Self.record("KnockManagementContracts1.V1.MessageTypes.Unarchive.Replace.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.MessageTypes.Unarchive.Replace.route) }
            Self.record("KnockManagementContracts1.V1.MessageTypes.Validate.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.MessageTypes.Validate.Run.route) }
            Self.record("KnockManagementContracts1.V1.MessageTypes.Discard.Replace.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.MessageTypes.Discard.Replace.route) }
            Self.record("KnockManagementContracts1.V1.MessageTypes.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.MessageTypes.List.route) }
            Self.record("KnockManagementContracts1.V1.MessageTypes.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.MessageTypes.Get.route) }
            Self.record("KnockManagementContracts1.V1.MessageTypes.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.MessageTypes.Upsert.route) }
            Self.record("KnockManagementContracts1.V1.MessageTypes.Delete.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.MessageTypes.Delete.route) }
            Self.record("KnockManagementContracts1.V1.Environments.Defaults.Get.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Environments.Defaults.Get.route) }
            Self.record("KnockManagementContracts1.V1.Environments.Defaults.Upsert.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Environments.Defaults.Upsert.route) }
            Self.record("KnockManagementContracts1.V1.Environments.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Environments.List.route) }
            Self.record("KnockManagementContracts1.V1.Environments.Create.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Environments.Create.route) }
            Self.record("KnockManagementContracts1.V1.Environments.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Environments.Get.route) }
            Self.record("KnockManagementContracts1.V1.Environments.Update.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Environments.Update.route) }
            Self.record("KnockManagementContracts1.V1.Environments.Delete.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Environments.Delete.route) }
            Self.record("KnockManagementContracts1.V1.Assets.Uploads.Create.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Assets.Uploads.Create.route) }
            Self.record("KnockManagementContracts1.V1.Assets.Archive.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Assets.Archive.route) }
            Self.record("KnockManagementContracts1.V1.Assets.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Assets.List.route) }
            Self.record("KnockManagementContracts1.V1.Assets.Create.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Assets.Create.route) }
            Self.record("KnockManagementContracts1.V1.Feedback.Create.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Feedback.Create.route) }
            Self.record("KnockManagementContracts1.V1.Templates.Preview.Run.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Templates.Preview.Run.route) }
            Self.record("KnockManagementContracts1.V1.Guides.Activate.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Guides.Activate.Run.route) }
            Self.record("KnockManagementContracts1.V1.Guides.Analytics.Get.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Guides.Analytics.Get.route) }
            Self.record("KnockManagementContracts1.V1.Guides.Validate.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Guides.Validate.Run.route) }
            Self.record("KnockManagementContracts1.V1.Guides.Discard.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Guides.Discard.Run.route) }
            Self.record("KnockManagementContracts1.V1.Guides.Unarchive.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts1.V1.Guides.Unarchive.Run.route) }
            Self.record("KnockManagementContracts1.V1.Guides.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Guides.List.route) }
            Self.record("KnockManagementContracts1.V1.Guides.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Guides.Get.route) }
            Self.record("KnockManagementContracts1.V1.Guides.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Guides.Upsert.route) }
            Self.record("KnockManagementContracts1.V1.Guides.Archive.route", expected: 2) { Benchmark.consume(KnockManagementContracts1.V1.Guides.Archive.route) }
        }
    }
#endif
