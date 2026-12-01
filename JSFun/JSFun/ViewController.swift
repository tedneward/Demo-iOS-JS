//
//  ViewController.swift
//  JSFun
//
//  Created by Ted Neward on 3/30/18.
//  Copyright © 2018 Neward & Associates. All rights reserved.
//

import UIKit
import JavaScriptCore

class ViewController: UIViewController {
    
    let context = JSContext()

    @IBOutlet weak var txtEntry: UITextField!
    @IBOutlet weak var lblOutput: UILabel!
    @IBOutlet weak var lblGlobals: UILabel!
    
    @IBAction func goPressed(_ sender: Any) {
        let expr = txtEntry.text
        let result = context?.evaluateScript(expr)
        lblOutput.text = result?.toString()
        
        displayGlobals()
    }
    func displayGlobals() {
        let global = context?.globalObject
        lblGlobals.text = global?.toDictionary().debugDescription
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
        displayGlobals()
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }


}

