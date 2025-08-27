import Foundation
import UIKit

class _ViewModel: ViewModel {}

class ViewModel: NSObject {
    let initialData: Any?
    
    weak var tableView: UITableView? = nil
    
    required init(_ initialData: Any? = nil) {
        self.initialData = initialData
        super.init()
    }
    
    func bind(_ tableView: UITableView?) {
        self.tableView = tableView
    }
    
    func removeSubcription() {}
}
