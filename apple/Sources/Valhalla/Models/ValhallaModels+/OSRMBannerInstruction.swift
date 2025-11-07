//    ValhallaMobile

import Foundation
/**
 * 
 *
 * @param distanceAlongGeometry 
 * @param primary 
 * @param secondary 
 */


public struct OSRMBannerInstruction {
  
  public var distanceAlongGeometry: Double?
  
  public var primary: BannerContent?
  
  public var secondary: BannerContent?
}

/**
 *
 *
 * @param text
 * @param type
 * @param modifier
 * @param components
 */


public struct BannerContent {
  
  public var text: String?
  
  public var type: String?
  
  public var modifier: String?
  
  public var components: [BannerContentComponentsInner]?
}

/**
 *
 *
 * @param text
 * @param type
 */


public struct BannerContentComponentsInner  {
  
  public var text: String?
  
  public var type: String?
}
