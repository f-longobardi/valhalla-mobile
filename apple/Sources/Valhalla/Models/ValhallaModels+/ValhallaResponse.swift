//    ValhallaMobile

import Foundation
import ValhallaModels

public protocol ValhallaResponse {}


public enum ValhallaAPIResponse: ValhallaResponse {
  case osrm(OSRMRouteResponse)
  case json(ValhallaModels.RouteResponse)
  // TODO: GPX and PBF
}

