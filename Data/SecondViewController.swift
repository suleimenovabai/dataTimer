//
//  SecondViewController.swift
//  Data
//
//  Created by Абай Сулейменов on 07.04.2026.
//

import UIKit

class SecondViewController: UIViewController {
    
    @IBOutlet weak var date1Label: UILabel!
    @IBOutlet weak var date2Label: UILabel!
    @IBOutlet weak var timerLabel: UILabel!
    
    var firstDate: Date?
    var secondDate: Date?
    var timerDate: Date?
    var timer: Timer?

    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let start = firstDate, let end = secondDate {
                date1Label.text = getFormattedDate(from: start)
                date2Label.text = getFormattedDate(from: end)
                timerDate = start
                timerLabel.text = getFormattedDate(from: start)
            }

        // Do any additional setup after loading the view.
    }
    
    func getFormattedDate(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US")
        formatter.dateFormat = "dd MMMM yyyy, EEE HH:mm"
        return formatter.string(from: date)
    }

    @IBAction func playButtonPressed(_ sender: Any) {
        timer?.invalidate()
                
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in guard let self = self, let end = self.secondDate else { return }
                    
            self.timerDate?.addTimeInterval(3600)
                    
            if let current = self.timerDate {
                self.timerLabel.text = self.getFormattedDate(from: current)
                        
                if current >= end {
                    self.timer?.invalidate()
                    self.timerLabel.text = self.getFormattedDate(from: end)
                }
            }
        }
    }
        
    @IBAction func stopButtonPressed(_ sender: Any) {
        timer?.invalidate()
    }
    
    @IBAction func restartButtonPressed(_ sender: Any) {
        timer?.invalidate()
        timerDate = firstDate
        
        if let start = firstDate {
            timerLabel.text = getFormattedDate(from: start)
        }
    }
}
