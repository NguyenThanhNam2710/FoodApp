import UIKit
import Foundation

class SplashViewController: ViewController {
    @IBOutlet weak var titleLabel: TypingLabel!
    
    override func setupUI() {
        super.setupUI()
        self.titleLabel.delegate = self
    }
    
}

extension SplashViewController: TypingLabelDelegate {
    func typingLabelDidFinishAnimating(_ typingLabel: TypingLabel) {
        UIView.animate(withDuration: 1) {
            self.titleLabel.alpha = 0
//            SceneManager.shared.start(LoginViewController())
        }
    }
    
}
