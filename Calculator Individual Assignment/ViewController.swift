//
//  ViewController.swift
//  Calculator Individual Assignment
//
//  Created by Ting Yu Zhe on 13/10/2026.
//

import UIKit

class ViewController: UIViewController {
    
    
    @IBOutlet weak var input: UILabel!
    
    @IBOutlet weak var answer: UILabel!
    
    @IBOutlet weak var num1: UIButton!
    
    @IBOutlet weak var num2: UIButton!
    
    @IBOutlet weak var num3: UIButton!
    
    @IBOutlet weak var num4: UIButton!
    
    @IBOutlet weak var num5: UIButton!
    
    @IBOutlet weak var num6: UIButton!
    
    @IBOutlet weak var num7: UIButton!
    
    @IBOutlet weak var num8: UIButton!
    
    @IBOutlet weak var num9: UIButton!
    
    @IBOutlet weak var num0: UIButton!
    
    @IBOutlet weak var dot: UIButton!
    
    @IBOutlet weak var doubleNum0: UIButton!
    
    @IBOutlet weak var equals: UIButton!
    
    @IBOutlet weak var AC: UIButton!
    
    @IBOutlet weak var delete: UIButton!
    
    @IBOutlet weak var modeSelector: UISegmentedControl!
    
    @IBOutlet weak var flip: UIButton!
    
    @IBOutlet weak var indicator: UILabel!
    
    @IBOutlet weak var colorSwitch: UISwitch!
    
    @IBOutlet weak var titleLabel: UILabel!
    
    
    var number = ""
    var flipped = false

    override func viewDidLoad() {
        super.viewDidLoad()



        num0.setTitle("0", for: .normal) //Changing the numbers title to default
        num1.setTitle("1", for: .normal)
        num2.setTitle("2", for: .normal)
        num3.setTitle("3", for: .normal)
        num4.setTitle("4", for: .normal)
        num5.setTitle("5", for: .normal)
        num6.setTitle("6", for: .normal)
        num7.setTitle("7", for: .normal)
        num8.setTitle("8", for: .normal)
        num9.setTitle("9", for: .normal)

        dot.setTitle(".", for: .normal)
        doubleNum0.setTitle("00", for: .normal)
    }

    func calculate(){
        if let value = Double(number) {

            var result = 0.0

            switch modeSelector.selectedSegmentIndex {

            case 0:
                // Celsius / Fahrenheit
                if flipped {
                    result = (value - 32) * 5 / 9
                } else {
                    result = value * 9 / 5 + 32
                }

            case 1:
                // Kilograms / Pounds
                if flipped {
                    result = value / 2.20462
                } else {
                    result = value * 2.20462
                }

            case 2:
                // Centimeters / meters
                if flipped {
                    result = value * 100
                } else {
                    result = value / 100
                }

            default:
                result = value
            }

            answer.text = String(format: "%.2f", result) //the answer always have 2 decimals behind
            
            
            
        }
    }
    
    
    

    
    @IBAction func flipTapped(_ sender: UIButton) {
        let oldAnswer = answer.text! //this tells the swift that this value is defienantly not nil. Getting the value dirrectly
        number = oldAnswer
        input.text = number

        flipped = !flipped

        if modeSelector.selectedSegmentIndex == 0 {
            indicator.text = flipped ? "°F → °C" : "°C → °F" //Conditional
        } else if modeSelector.selectedSegmentIndex == 1 {
            indicator.text = flipped ? "lb → kg" : "kg → lb"
        } else {
            indicator.text = flipped ? "m → cm" : "cm → m"
        }

        calculate()
    }
    
    
    @IBAction func modeChanged(_ sender: UISegmentedControl) {

        //selecting the bottom segment control
        flipped = false

        if modeSelector.selectedSegmentIndex == 0 {
            indicator.text = "°C → °F"

        } else if modeSelector.selectedSegmentIndex == 1 {
            indicator.text = "kg → lb"

        } else if modeSelector.selectedSegmentIndex == 2 {
            indicator.text = "cm → m"
        }

        calculate()
    }
    
    
    @IBAction func numberTapped(_ sender: UIButton) {
        if let value = sender.currentTitle {
            if value == "." {
                if number.contains(".") == false {
                    if number == "" { //prevent input from having . only
                        number = "0."
                    } else {
                        number += "."
                    }
                }
            } else {
                if number == "0" && value != "00" {
                    number = value //preventing result to have a 0 starting like example 05
                } else {
                    if number == "" && value == "00" {
                        number = "0"
                    } else {
                        number += value //add the number
                    }
                }
            }

            input.text = number
            calculate()
        }
    }
    
    
    
    @IBAction func calculateAns(_ sender: UIButton) {
        if !number.contains(".") {
            number += ".00"
        } //Adds .00 when entered

        input.text = number
        calculate()
    }
    
    
    
    @IBAction func deleteTaped(_ sender: UIButton) {
        if !number.isEmpty {
            number.removeLast()
        }

        if number.isEmpty {
            input.text = ""
            answer.text = ""
        } else {
            input.text = number
            calculate()
        }
    }
    
    
    
    
    @IBAction func clearTapped(_ sender: UIButton) {
        number = ""
        input.text = ""
        answer.text = ""
    }
    
    

    @IBAction func modeToggle(_ sender: UISwitch) {
        //On and off to change app colour
        if sender.isOn {
            view.backgroundColor = .black
            titleLabel.textColor = .white
            indicator.textColor = .white
            
            
        }else{
            view.backgroundColor = .white
            titleLabel.textColor = .black
            indicator.textColor = .black


        }

    }
    
    
    
    
    
    
    
}

