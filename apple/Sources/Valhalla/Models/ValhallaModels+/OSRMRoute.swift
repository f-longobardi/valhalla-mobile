//    ValhallaMobile



/**
 * 
 *
 * @param distance The distance traveled by the route, in double meters.
 * @param duration The estimated travel time, in double number of seconds.
 * @param geometry 
 * @param weight 
 * @param weightName 
 * @param legs 
 */

import Foundation

public struct OSRMRoute: Codable {
  
  /* The distance traveled by the route, in double meters. */
  public var distance: Double?
  
  /* The estimated travel time, in double number of seconds. */
  public var duration: Double?
  
  public var geometry: String?
  
  public var weight: Double?
  
  public var weight_name: String?
  
  public var legs: [OSRMRouteLeg]?
  
}
