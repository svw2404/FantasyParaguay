//
//  ViewControllerPlantilla.swift
//  FantasyParaguay
//
//  Created by Sebas on 2023-03-30.
//

import UIKit

class ViewControllerPlantilla: UIViewController {
    
    @IBOutlet weak var fondo: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()
        print("hola2")
        let screenSize: CGRect = UIScreen.main.bounds
        fondo.frame = CGRect(x: 0, y: 0, width: screenSize.width, height: screenSize.height)
        popUpView.layer.cornerRadius = 24
        popUpView.isHidden = true
    }
    
    @IBAction func goalkeeper(_ sender: Any) {
        print("keeper tapped")
        popUpView.isHidden = false
    }
    
    @IBOutlet var goalkeeper: UITapGestureRecognizer!
    
    @IBAction func defense1(_ sender: Any) {
        print("defense1 tapped")
        popUpView.isHidden = false
    }
    
    @IBOutlet var defense1: UITapGestureRecognizer!
    
    @IBAction func defense2(_ sender: Any) {
        print("defense2 tapped")
        popUpView.isHidden = false
    }
    
    @IBOutlet var defense2: UITapGestureRecognizer!
    
    @IBAction func defense3(_ sender: Any) {
        print("defense3 tapped")
        popUpView.isHidden = false
    }
    
    @IBOutlet var defense3: UITapGestureRecognizer!
    
    @IBAction func defense4(_ sender: Any) {
        print("defense4 tapped")
        popUpView.isHidden = false
    }
    
    @IBOutlet var defense4: UITapGestureRecognizer!
    
    @IBAction func midfielder1(_ sender: Any) {
        print("midfielder1 tapped")
        popUpView.isHidden = false
    }
    
    @IBOutlet var midfielder1: UITapGestureRecognizer!
    
    @IBAction func midfielder2(_ sender: Any) {
        print("midfielder2 tapped")
        popUpView.isHidden = false
    }
    
    @IBOutlet var midfielder2: UITapGestureRecognizer!
    
    @IBAction func midfielder3(_ sender: Any) {
        print("midfielder3 tapped")
        popUpView.isHidden = false
    }
    
    @IBOutlet var midfielder3: UITapGestureRecognizer!
    
    @IBAction func striker1(_ sender: Any) {
        print("striker1 tapped")
        popUpView.isHidden = false
    }
    
    @IBOutlet var striker1: UITapGestureRecognizer!
    
    @IBAction func striker2(_ sender: Any) {
        print("striker2 tapped")
        popUpView.isHidden = false
    }
    
    @IBOutlet var striker2: UITapGestureRecognizer!
    
    @IBAction func striker3(_ sender: Any) {
        print("striker3 tapped")
        popUpView.isHidden = false
    }
    
    @IBOutlet var striker3: UITapGestureRecognizer!
    
    @IBAction func goalkeeper2(_ sender: Any) {
        print("goalkeeper2 tapped")
        popUpView.isHidden = false
    }
    
    @IBOutlet var goalkeeper2: UITapGestureRecognizer!
    
    @IBAction func defense5(_ sender: Any) {
        print("defense5 tapped")
        popUpView.isHidden = false
    }
    
    @IBOutlet var defense5: UITapGestureRecognizer!
    
    @IBAction func midfielder4(_ sender: Any) {
        print("midfielder4 tapped")
        popUpView.isHidden = false
    }
    
    @IBOutlet var midfielder4: UITapGestureRecognizer!
    
    @IBAction func midfielder5(_ sender: Any) {
        print("midfielder5 tapped")
        popUpView.isHidden = false
    }
    
    @IBOutlet var midfielder5: UITapGestureRecognizer!
    
    @IBOutlet weak var popUpView: UIView!
    
    @IBAction func cancel(_ sender: Any) {
        popUpView.isHidden = true
    }
    
}
