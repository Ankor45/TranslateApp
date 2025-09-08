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
    private(set)var sourceLanguage: Languages = .russian
    private(set)var sourceText = ""
    private(set)var destinationLanguage: Languages = .english
    private(set)var destinationText = ""
    let allLanguages = Languages.allCases.self
    //MARK: - Lifecycle
    private init() {}
    
    //MARK: - Methods
    public func translate(_ text: String,_ from: Languages? = nil, to : Languages, completition: @escaping (() -> Void)) {
        APICaller.shared.translateText(with: text, from: from, to: to) { response in
            self.translationResponse = response
            self.sourceLanguage = self.findLanguage(response.sourceLanguage)
            self.destinationLanguage = self.findLanguage(response.destinationLanguage)
            self.sourceText = response.sourceText.capitalized
            self.destinationText = response.destinationText.capitalized
            completition()
        }
    }
    public func setSourceLanguage(_ language: Languages) {
        sourceLanguage = language
    }
    public func setDestinationLanguage(_ language: Languages) {
        destinationLanguage = language
    }
    public func swapLanguages() {
        let tempLanguage = sourceLanguage
        sourceLanguage = destinationLanguage
        destinationLanguage = tempLanguage
        let tempText = sourceText
        sourceText = destinationText
        destinationText = tempText
    }
    public func clearText() {
        destinationText = ""
        sourceText = ""
    }
    private func findLanguage(_ str: String) -> Languages {
        for language in allLanguages {
            if language.rawValue == str {
                return language
            }
        }
        return .russian
    }
}
