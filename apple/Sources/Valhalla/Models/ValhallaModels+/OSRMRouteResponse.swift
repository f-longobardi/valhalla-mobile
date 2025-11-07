//    ValhallaMobile


/**
 * 
 *
 * @param code 
 * @param message 
 * @param dataVersion 
 * @param waypoints 
 * @param routes 
 */


public struct OSRMRouteResponse: Codable {

    public var code: OSRMRouteResponse.Code
  
    public var message: String?

    public var data_version: String?

    public var waypoints: [OSRMWaypoint]?

    public var routes: [OSRMRoute]?

    /**
     * 
     *
     * Values: Ok,InvalidUrl,InvalidService,InvalidVersion,InvalidOptions,InvalidQuery,InvalidValue,NoSegment,TooBig,NoRoute,NoTable,NotImplemented,NoTrips
     */
  
  public enum Code: String, Codable {
        case Ok = "Ok"
        case InvalidUrl = "InvalidUrl"
        case InvalidService = "InvalidService"
        case InvalidVersion = "InvalidVersion"
        case InvalidOptions = "InvalidOptions"
        case InvalidQuery = "InvalidQuery"
        case InvalidValue = "InvalidValue"
        case NoSegment = "NoSegment"
        case TooBig = "TooBig"
        case NoRoute = "NoRoute"
        case NoTable = "NoTable"
        case NotImplemented = "NotImplemented"
        case NoTrips = "NoTrips"
    }
}
