import UIKit
import AudioToolbox

protocol TypingLabelDelegate: AnyObject {
    func typingLabelDidFinishAnimating(_ typingLabel: TypingLabel)
}

@IBDesignable
class TypingLabel: UILabel {
    public var delegate: TypingLabelDelegate?
    // MARK: - Inspectables
    @IBInspectable var characterDelay: Double = 0.1
    @IBInspectable var animatedText: String = "" {
        didSet {
            text = ""
            animateTyping(text: animatedText)
        }
    }
    @IBInspectable var soundEnabled: Bool = true
    
    
    // MARK: - Animation Function
    func animateTyping(text: String) {
        self.text = ""
        DispatchQueue.global(qos: .userInitiated).async {
            for (index, char) in text.enumerated() {
                DispatchQueue.main.asyncAfter(deadline: .now() + self.characterDelay * Double(index)) {
                    self.text?.append(char)
                    if self.soundEnabled, char != " " {
                        self.playSound()
                    }
                    
                    // Call completion only after the last character
                    if index == text.count - 1 {
                        DispatchQueue.main.asyncAfter(deadline: .now() + self.characterDelay) {
                            self.delegate?.typingLabelDidFinishAnimating(self)
                        }
                    }
                }
            }
        }
    }
    
    // MARK: - Play System Sound
    private func playSound() {
        AudioServicesPlaySystemSound(1104)
    }
}
