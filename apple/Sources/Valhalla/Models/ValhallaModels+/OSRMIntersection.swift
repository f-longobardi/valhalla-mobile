//    ValhallaMobile

import Foundation

/**
 * 
 *
 * @param location 
 * @param bearings 
 * @param classes 
 * @param entry 
 * @param `in` 
 * @param `out` 
 * @param lanes 
 */


public struct OSRMIntersection: Codable {
  
  public var location: [Double]?
  
  public var bearings: [Int]?
  
  public var classes: [String]?
  
  public var entry: [Bool]?
  
  public var `in`: Int?
  
  public var out: Int?
  
  public var lanes: [OSRMLane]?
}


/**
 *
 *
 * @param indications
 * @param valid
 */


public struct OSRMLane: Codable {
  
  public var indications: [String]?
  
  public var valid: [Bool]
}
