import UIKit

class ViewController: UIViewController {
    var game = FindPair()
    
    @IBOutlet weak var winLabel: UILabel!
    @IBOutlet var arrayButton: [UIButton]!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        winLabel.isHidden = true
        updateView()
    }
    
    @IBAction func restart(_ sender: UIButton) {
        game.restart()
        updateView()
        winLabel.isHidden = true
    }
    
    @IBAction func clickButton(_ sender: UIButton) {
        guard let index = arrayButton.firstIndex(of: sender) else { return }
        game.choose(at: index)
        updateView()
        
        if game.checkWin() {
            winLabel.isHidden = false
            winLabel.text = "🎉 Победа!"
            winLabel.textColor = .systemGreen
        }
    }
    
    func updateView() {
        for i in 0..<arrayButton.count {
            let button = arrayButton[i]
            let cell = game.cells[i]
            if cell.isOpen {
                button.setTitle(cell.emoji, for: .normal)
                button.isEnabled = false
            } else {
                button.setTitle("", for: .normal)
                button.isEnabled = true
            }
        }
    }
}
