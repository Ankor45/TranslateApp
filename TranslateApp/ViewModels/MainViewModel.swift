//
//  MainViewModel.swift
//  TranslateApp
//
//  Created by Andrei Kovryzhenko on 05.09.2025.
//

import Foundation

final class MainViewModel {
    static let shared = MainViewModel()
    
    //MARK: - Properties
    private(set)var translationResponse: TranslationResponse?
    
    //MARK: - Lifecycle
    private init() {}
    
    //MARK: - Methods
    public func translate(_ text: String,_ from: Languages? = nil, to : Languages, completition: @escaping (() -> Void)) {
        APICaller.shared.translateText(with: text, from: from, to: to) { response in
            self.translationResponse = response
            completition()
        }
    }
}
