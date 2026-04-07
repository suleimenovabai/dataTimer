//
//  ViewController.swift
//  Data
//
//  Created by Абай Сулейменов on 07.04.2026.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var datePicker1: UIDatePicker!
    @IBOutlet weak var datePicker2: UIDatePicker!
    @IBOutlet weak var startButton: UIButton!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        datePicker1.preferredDatePickerStyle = .compact
        datePicker2.preferredDatePickerStyle = .compact
        datePicker1.datePickerMode = .dateAndTime
        datePicker2.datePickerMode = .dateAndTime
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "SecondVC" {
            if let destinationVC = segue.destination as? SecondViewController {
                destinationVC.firstDate = datePicker1.date
                destinationVC.secondDate = datePicker2.date
            }
        }
    }
}

