//    ValhallaMobile

import Foundation

/**
 * 
 *
 * @param distanceFromStart 
 * @param geometryIndex 
 * @param waypointIndex 
 */

public struct OSRMViaWaypoint: Codable {
  
  public var distanceFromStart: Double?
  
  public var geometryIndex: Int?
  
  public var waypointIndex: Int?
  
  public enum CodingKeys: String,CodingKey {
    case distanceFromStart = "distance_from_start"
    case geometryIndex = "geometry_index"
    case waypointIndex = "waypoint_index"
  }
}
