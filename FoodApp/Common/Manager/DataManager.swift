import Foundation

class DataManager {
   private init() { }
    
    public static let shared = DataManager()
    
    var styleConfigured: Style = .light
    var isAutoStyle: Bool = false
}
