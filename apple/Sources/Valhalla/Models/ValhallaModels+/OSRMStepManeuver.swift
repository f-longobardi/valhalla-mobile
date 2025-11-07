//    ValhallaMobile


import Foundation

/**
 * 
 *
 * @param location 
 * @param bearingBefore 
 * @param bearingAfter 
 * @param type 
 * @param modifier 
 * @param exit 
 */


public struct OSRMStepManeuver: Codable {
  
  public var location: [Double]?
  
//  @Json(name = "bearing_before")
  public var bearingBefore: Int?
  
//  @Json(name = "bearing_after")
  public var bearingAfter: Int?
  
//  @Json(name = "type")
  public var type: String?
  
//  @Json(name = "modifier")
  public var modifier: String?
  
//  @Json(name = "exit")
  public var exit: Int?
  
  public enum CodingKeys: String, CodingKey {
    case bearingBefore = "bearing_before"
    case bearingAfter = "bearing_after"
    case location
    case type
    case modifier
    case exit
  }
}
