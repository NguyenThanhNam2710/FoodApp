import Foundation

enum Style: Int {
    case light = 1
    case dark = 2
}

protocol StyleProtocol {
    var style: Style {get}
    func setupStyle(_ style: Style)
    func styleChanged(_ style: Style)
}
