public import Knock_Management

extension Knock.Management.API {
    public enum Laws {}
}

extension Knock.Management.API.Laws {
    public static func reads(_ call: Knock.Management.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Knock.Management.API.router)
    }
}
