//    ValhallaMobile

import Foundation

/**
 * 
 *
 * @param distance The distance traveled by the route, in double meters.
 * @param duration The estimated travel time, in double number of seconds.
 * @param geometry 
 * @param weight 
 * @param name 
 * @param ref 
 * @param pronunciation 
 * @param destinations 
 * @param exits 
 * @param mode 
 * @param maneuver 
 * @param intersections 
 * @param rotaryName 
 * @param rotaryPronunciation 
 * @param drivingSide 
 * @param voiceInstructions 
 * @param bannerInstructions 
 */


public struct OSRMRouteStep: Codable {
  
  /* The distance traveled by the route, in double meters. */
  public var distance: Double?
  
  /* The estimated travel time, in double number of seconds. */
  public var duration: Double?
  
  public var geometry: String?
  
  public var weight: Double?
  
  public var name: String?
  
  public var ref: String?
  
  public var pronunciation: String?
  
  public var destinations: String?
  
  public var exits: String?
  
  public var mode: String?
  
  public var maneuver: OSRMStepManeuver?
  
  public var intersections: [OSRMIntersection]?
  
  public var rotaryName: String?
  
  public var rotaryPronunciation: String?
  
  public var drivingSide: OSRMRouteStep.DrivingSide?
  
  public var voiceInstructions: [OSRMVoiceInstruction]?
  
  public var bannerInstructions: [OSRMBannerInstruction]?

    /**
     * 
     *
     * Values: left,right
     */
    
  public enum DrivingSide: String, Codable {
    case left = "left"
    case right = "right"
  }
  
  public enum CodingKeys: String,CodingKey {
    case rotaryName = "rotary_name"
    case rotaryPronunciation = "rotary_pronunciation"
    case drivingSide = "driving_side"
  }
}
