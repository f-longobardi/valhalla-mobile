import ValhallaObjc
import ValhallaModels
import ValhallaConfigModels

public protocol ValhallaProviding {
  
  init(_ config: ValhallaConfig) throws
  
  init(configPath: String) throws
  
  func route(request: RouteRequest) throws -> ValhallaAPIResponse
}

public final class Valhalla: ValhallaProviding {
  private let actor: ValhallaWrapper?
  private let configPath: String
  
  public convenience init(_ config: ValhallaConfig) throws {
    let configURL = try ValhallaFileManager.saveConfigTo(config)
    try self.init(configPath: configURL.relativePath)
  }
  
  public required init(configPath: String) throws {
    do {
      try ValhallaFileManager.injectTzdataIntoLibrary()
    } catch {
      fatalError("tzdata was not injected into Bundle.main. This can be avoided by including tzdata.tar in your main bundle.")
    }
    
    self.configPath = configPath
    do {
      self.actor = try ValhallaWrapper(configPath: configPath)
    } catch let error as NSError {
      throw ValhallaError.valhallaError(error.code, error.domain)
    } catch {
      throw ValhallaError.valhallaError(-1, error.localizedDescription)
    }
  }
  
  public func route(request: RouteRequest) throws -> ValhallaAPIResponse {
    let requestData = try JSONEncoder().encode(request)
    guard let requestStr = String(data: requestData, encoding: .utf8) else {
      throw ValhallaError.encodingNotUtf8("requestStr")
    }
    
    let resultStr = route(rawRequest: requestStr)
    guard let resultData = resultStr.data(using: .utf8) else {
      throw ValhallaError.encodingNotUtf8("resultData")
    }
    
    if let error = try? JSONDecoder().decode(ValhallaErrorModel.self, from: resultData) {
      throw ValhallaError.valhallaError(error.code, error.message)
    }
    
    // Decode based on format
    switch request.directionsOptions?.format {
    case .json:
      let response = try JSONDecoder().decode(ValhallaModels.RouteResponse.self, from: resultData)
      return .json(response)  // Using enum case
    case .osrm:
      let response = try JSONDecoder().decode(OSRMRouteResponse.self, from: resultData)
      return .osrm(response)   // Using enum case
    default:
      preconditionFailure("Unhandled format: \(String(describing: request.directionsOptions?.format))")
    }
  }
  
  public func route(rawRequest request: String) -> String {
    actor!.route(request)
  }
}

