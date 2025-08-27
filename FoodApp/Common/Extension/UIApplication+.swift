import Foundation
import UIKit

extension UIApplication {
    
    class func topViewController(_ viewController: UIViewController? = nil) -> UIViewController? {
        let startController: UIViewController?
        if let vc = viewController {
            startController = vc
        } else {
            if #available(iOS 13.0, *) {
                startController = UIApplication.shared
                    .connectedScenes
                    .compactMap { $0 as? UIWindowScene }
                    .first(where: { $0.windows.contains { $0.isKeyWindow } })?
                    .windows
                    .first(where: { $0.isKeyWindow })?
                    .rootViewController
            } else {
                startController = UIApplication.shared.windows.first(where: { $0.isKeyWindow })?.rootViewController
            }
        }
        
        if let nav = startController as? UINavigationController {
            return topViewController(nav.visibleViewController)
        }
        if let tab = startController as? UITabBarController {
            if let selected = tab.selectedViewController {
                return topViewController(selected)
            }
        }
        if let presented = startController?.presentedViewController {
            return topViewController(presented)
        }
        return startController
    }
    
    class func topNavigationController(_ viewController: UIViewController? = nil) -> UINavigationController? {
        let startController: UIViewController?
        if let vc = viewController {
            startController = vc
        } else {
            if #available(iOS 13.0, *) {
                startController = UIApplication.shared
                    .connectedScenes
                    .compactMap { $0 as? UIWindowScene }
                    .first(where: { $0.windows.contains { $0.isKeyWindow } })?
                    .windows
                    .first(where: { $0.isKeyWindow })?
                    .rootViewController
            } else {
                startController = UIApplication.shared.windows.first(where: { $0.isKeyWindow })?.rootViewController
            }
        }
        
        if let nav = startController as? UINavigationController {
            return nav
        }
        if let tab = startController as? UITabBarController {
            if let selected = tab.selectedViewController {
                return selected.navigationController
            }
        }
        return startController?.navigationController
    }
}
