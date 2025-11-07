//    ValhallaMobile


/**
 * 
 *
 * @param distance The distance traveled by the route, in double meters.
 * @param duration The estimated travel time, in double number of seconds.
 * @param weight 
 * @param summary 
 * @param steps 
 * @param `annotation` 
 * @param viaWaypoints A Mapbox and Valhalla extension which indicates which waypoints are passed through rather than creating a new leg.
 */

public struct OSRMRouteLeg: Codable {
  
  /* The distance traveled by the route, in double meters. */
  public var distance: Double?
  
  /* The estimated travel time, in double number of seconds. */
  public var duration: Double?
  
  public var weight: Double?
  
  public var summary: String?
  
  public var steps: [OSRMRouteStep]?
  
  public var annotation: OSRMAnnotation?
  
  /* A Mapbox and Valhalla extension which indicates which waypoints are passed through rather than creating a new leg. */
  public var viaWaypoints: [OSRMViaWaypoint]?
}
