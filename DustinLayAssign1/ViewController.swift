//
//  ViewController.swift
//  DustinLayAssign1
//
//  Created by Dustin Lay on 1/29/26.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var numToConvert: UITextField!
    @IBOutlet weak var outputLabel: UILabel!
    
    @IBOutlet weak var unitToConvert: UIButton!
    @IBAction func ChangeUnit(_ sender: Any)
    {
        let actionSheet = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        let FCAction = UIAlertAction(title: "Fahrenheit -> Celsius", style: .default)
        { _ in
            self.unitToConvert.setTitle("Fahrenheit -> Celsius", for: .normal)
        }
        actionSheet.addAction(FCAction)
        let CFAction = UIAlertAction(title: "Celsius -> Fahrenheit", style: .default)
        { _ in
            self.unitToConvert.setTitle("Celsius -> Fahrenheit", for: .normal)
        }
        actionSheet.addAction(CFAction)
        let MKAction = UIAlertAction(title: "Miles -> Kilometers", style: .default)
        { _ in
            self.unitToConvert.setTitle("Miles -> Kilometers", for: .normal)
        }
        actionSheet.addAction(MKAction)
        let KMAction = UIAlertAction(title: "Kilometers -> Miles", style: .default)
        { _ in
            self.unitToConvert.setTitle("Kilometers -> Miles", for: .normal)
        }
        actionSheet.addAction(KMAction)
        //Adds to the screen
        present(actionSheet, animated: true)
    }
    
    @IBAction func calculate(_ sender: Any)
    {
        let numToConvert = Double(numToConvert.text!)!
        let units = unitToConvert.title(for: .normal)
        
        if units == "Fahrenheit -> Celsius"
        {
            let result = (Double(numToConvert) - 32) * 5/9
            outputLabel.text = String(format: "%.5f", result) + " C"
        }
        else if units == "Celsius -> Fahrenheit"
        {
            let result = (Double(numToConvert) * 9/5) + 32
            outputLabel.text = String(format: "%.5f", result) + " F"
        }
        else if units == "Miles -> Kilometers"
        {
            let result = Double(numToConvert) / 0.621371
            outputLabel.text = String(format: "%.5f", result) + " Kilometers"
        }
        else if units == "Kilometers -> Miles"
        {
            let result = Double(numToConvert) * 0.621371
            outputLabel.text = String(format: "%.5f", result) + " Miles"
        }
        
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

