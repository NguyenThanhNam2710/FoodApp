import UIKit
import Foundation

class SceneManager {
    public static let shared = SceneManager()
    
    private init() {}
    
    private var window: UIWindow!
    var style: Style = .dark
    
    func config(_ window: UIWindow) {
        self.window = window
        self.window.makeKeyAndVisible()
        self.start(SplashViewController())
    }
    
    func start(_ viewController: UIViewController, type: ShowType = .root, initialData: Any? = nil) {
//        if let data = initialData,
//           let receivableVC = viewController as? InitialDataReceivable {
//            receivableVC.initialData(data)
//        }
        
        switch type {
        case .root:
            self.window.rootViewController = self.makeNavigation(viewController: viewController)
        case .push:
            self.getRootNavigation()?.show(viewController, sender: nil)
        case .present:
            self.getTopViewController()?.present(viewController, animated: true, completion: nil)
        }
    }
    
    func start(_ storyboard: UIStoryboard, withIdentifier: String, type: ShowType = .root, initialData: Any? = nil) {
        self.start(storyboard.instantiateViewController(withIdentifier: withIdentifier), type: type, initialData: initialData)
    }
    
    func start(storyboardName: String, bundle: Bundle? = nil, withIdentifier: String, type: ShowType = .root, initialData: Any? = nil) {
        let storyboard = UIStoryboard(name: storyboardName, bundle: bundle)
        self.start(storyboard, withIdentifier: withIdentifier, type: type, initialData: initialData)
    }
    
    func back(_ showType: ShowType = .push, completion: (()->Void)? = nil) {
        switch showType {
        case .push:
            var vc = window.rootViewController
            if let presentedViewController = self.getCurrentNavigation(vc)?.presentedViewController {
                vc = presentedViewController
            }
            self.getCurrentNavigation(vc)?.popViewController(animated: true)
            completion?()
        case .present:
            self.dismiss(completion: completion)
        default:
            break
        }
    }
    
    func dismiss(completion: (()->Void)? = nil) {
        if let _ = self.visibleNavigation()?.presentedViewController {
            self.visibleNavigation()?.dismiss(animated: true) {
                completion?()
            }
        } else {
            self.visibleNavigation()?.popViewController(animated: true)
            completion?()
        }
    }
    
    func visibleNavigation(_ viewController: UIViewController? = nil) -> UINavigationController? {
        return self.getCurrentNavigation(viewController ?? window.rootViewController)
    }
}

private extension SceneManager {
    func makeNavigation(viewController: UIViewController) -> UINavigationController {
        return UINavigationController(rootViewController: viewController)
    }
    
    func getTopViewController() -> UIViewController? {
        return UIApplication.topViewController()
    }
    
    func getRootNavigation() -> UINavigationController? {
        var rootVC = self.window.rootViewController
        if let presentVC = self.getCurrentNavigation(rootVC)?.presentedViewController {
            rootVC = presentVC
        }
        return self.getCurrentNavigation(rootVC)
    }
    
    func getCurrentNavigation(_ viewController: UIViewController?) -> UINavigationController? {
        if let _ = UIApplication.topNavigationController(viewController) {
            return UIApplication.topNavigationController(viewController)
        } else if let vc = viewController {
            if let presentedVC = vc.presentedViewController {
                return self.getCurrentNavigation(presentedVC)
            } else if let navi = vc as? UINavigationController {
                return navi
            }
        }
        return nil
    }
}
