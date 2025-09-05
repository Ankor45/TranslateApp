//
//  TranslationModel.swift
//  TranslateApp
//
//  Created by Andrei Kovryzhenko on 05.09.2025.
//

import Foundation

struct TranslationResponse: Codable {
    let sourceLanguage, sourceText, destinationLanguage, destinationText: String

    enum CodingKeys: String, CodingKey {
        case sourceLanguage = "source-language"
        case sourceText = "source-text"
        case destinationLanguage = "destination-language"
        case destinationText = "destination-text"
    }
}
