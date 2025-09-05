//
//  ViewController.swift
//  TranslateApp
//
//  Created by Andrei Kovryzhenko on 03.09.2025.
//

import UIKit

class MainViewController: UIViewController {

    private let viewModel = MainViewModel.shared
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemRed
        
        viewModel.translate("你好 - 你好", .chineseCh, to: .russian) {
            print(self.viewModel.translationResponse ?? "nope")
        }
        viewModel.translate("Hola", to: .russian) {
            print(self.viewModel.translationResponse ?? "nope")
        }
    }
}


