import Foundation
import UIKit

class ViewController: UIViewController, StyleProtocol {
    @IBOutlet weak var tableView: UITableView?
    @IBOutlet weak var navigationBarHeightConstraint: NSLayoutConstraint?
    @IBOutlet weak var bottomConstraintBottomButton: NSLayoutConstraint?
    
    var viewModel: ViewModel!
    var isIgnoreStyle: Bool = false
    var style: Style = DataManager.shared.styleConfigured
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if self.viewModel == nil {
            self.viewModel = _ViewModel()
        }
        self.setupUI()
        self.bind()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.setupStyle(self.getStyle())
        if self.bottomConstraintBottomButton != nil {
            NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillAppear(notification:)), name: UIResponder.keyboardWillShowNotification, object: nil)
            NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillDisappear(notification:)), name: UIResponder.keyboardWillHideNotification, object: nil)
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.viewModel.removeSubcription()
        if self.bottomConstraintBottomButton != nil {
            NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillShowNotification , object: nil)
            NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillHideNotification , object: nil)
        }
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        switch self.style {
        case .light:
            if #available(iOS 13.0, *) {
                return .darkContent
            } else {
                return .default
            }
        case .dark:
            return .lightContent
        }
    }
    
    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        if #available(iOS 13.0, *) {
            if self.traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) {
                SceneManager.shared.style = self.getStyle()
                self.styleChanged(self.getStyle())
            }
        }
    }
    
    deinit {
        print(#function)
    }
    
    //    lazy var viewModel_ = self.viewModel(AnyViewModel.self)
    func viewModel<T: ViewModel>(_ type: T.Type) -> T {
        return self.viewModel as! T
    }
    
    func setupStyle(_ style: Style) {
        self.setNeedsStatusBarAppearanceUpdate()
        if isIgnoreStyle {
            return
        }
        self.style = style
    }
    
    func styleChanged(_ style: Style) {
        self.style = style
        self.setupStyle(style)
    }
    
    @objc
    func keyboardWillAppear(notification: NSNotification?) {
        self.handleKeyboardWillAppear()
        guard let keyboardFrame = notification?.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue else {
            return
        }
        
        let keyboardHeight: CGFloat = keyboardFrame.cgRectValue.height
        var sizeSafeAreaBottom: CGFloat = 0
        
        if #available(iOS 11.0, *) {
            let keyWindow = UIApplication.shared.keyWindow
            let bottom = keyWindow?.safeAreaInsets.bottom ?? 0
            sizeSafeAreaBottom = bottom
        }
        
        self.bottomConstraintBottomButton?.constant = keyboardHeight > 0 ? keyboardHeight + 16 - sizeSafeAreaBottom : 24
        UIView.animate(withDuration: 0) {
            self.view.setNeedsLayout()
            self.view.layoutIfNeeded()
        }
    }
    
    @objc
    func keyboardWillDisappear(notification: NSNotification?) {
        bottomConstraintBottomButton?.constant = 24
        UIView.animate(withDuration: 0) {
            self.view.setNeedsLayout()
            self.view.layoutIfNeeded()
            self.handleKeyboardWillDisappear()
        }
    }
    
    //MARK: - Function
    func setupUI() {
        self.style = self.getStyle()
        SceneManager.shared.style = self.getStyle()
        self.navigationController?.isNavigationBarHidden = true
        if #available(iOS 15.0, *) {
            self.tableView?.sectionHeaderTopPadding = 0
        }
    }
    
    func bind() {
        self.viewModel.bind(self.tableView)
    }
    
    func handleKeyboardWillAppear() {
        
    }
    
    func handleKeyboardWillDisappear() {
        
    }
}

extension ViewController {
    func getStyle() -> Style {
        if DataManager.shared.isAutoStyle {
            if #available(iOS 12.0, *) {
                let style = self.traitCollection.userInterfaceStyle
                switch style {
                case .light:
                    return .light
                case .dark:
                    return .dark
                case .unspecified:
                    return .light
                @unknown default:
                    return .light
                }
            } else {
                return DataManager.shared.styleConfigured
            }
        } else {
            return DataManager.shared.styleConfigured
        }
    }
    
}
