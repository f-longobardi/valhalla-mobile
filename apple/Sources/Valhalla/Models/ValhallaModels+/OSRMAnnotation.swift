//    ValhallaMobile

import Foundation

/**
 * 
 *
 * @param distance The distance, in metres, between each pair of coordinates
 * @param duration The duration between each pair of coordinates, in seconds
 * @param datasources 
 * @param nodes 
 * @param weight 
 * @param speed 
 * @param metadata 
 */

public struct OSRMAnnotation: Codable {
  
  /* The distance, in metres, between each pair of coordinates */
  public var distance: [Double]
  
  /* The duration between each pair of coordinates, in seconds */
  public var duration: [Double]
  
  public var datasources: [Int]
  
  public var nodes: [Int]?
  
  public var weight: [Int]?
  
  public var speed: [Double]?

  public var metadata: OSRMAnnotationMetadata?
}

/**
 *
 *
 * @param datasourceNames
 */


public struct OSRMAnnotationMetadata: Codable {

  public var datasource_names: [String]?
  
}
