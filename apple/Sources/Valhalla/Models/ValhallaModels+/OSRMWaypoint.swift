//    ValhallaMobile
import Foundation

public struct OSRMWaypoint: Codable {
  
  public var name: String?
  
  public var location: [Double]?
  
  public var distance: Double?
  
  public var hint: String?
}
