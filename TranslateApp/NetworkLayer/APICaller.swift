//
//  NetworkLayer.swift
//  TranslateApp
//
//  Created by Andrei Kovryzhenko on 05.09.2025.
//

import Foundation

final class APICaller {
    static let shared = APICaller()
    
    //MARK: - Initializers
    private init() {}
    
    //MARK: - Public methods
    public func translateText(
        with text: String,
        from sourceLanguage: Languages? = nil ,
        to destinationLanguage: Languages,
        completion: @escaping (TranslationResponse) -> Void
    ) {
        guard var urlComponents = URLComponents(string: "https://ftapi.pythonanywhere.com/translate") else { return }
        var parameters: [String: Any] = [
            "text": text.lowercased(),
            "dl": destinationLanguage.rawValue,
        ]
        parameters["sl"] = sourceLanguage?.rawValue
        
        urlComponents.queryItems = parameters.compactMap { URLQueryItem(name: $0.key, value: "\($0.value)") }
        guard let url = urlComponents.url else { return }
        let request = URLRequest(url: url)
        
        URLSession.shared.dataTask(with: request) { data, _, error in
            guard let data = data, error == nil else { return }
            do {
                let jsonData = try JSONDecoder().decode(TranslationResponse.self, from: data)
                let decodedSource = jsonData.sourceText.removingPercentEncoding ?? jsonData.sourceText
                let decodedDestination = jsonData.destinationText.removingPercentEncoding ?? jsonData.destinationText
                completion(
                    TranslationResponse(
                        sourceLanguage: jsonData.sourceLanguage,
                        sourceText: decodedSource,
                        destinationLanguage: jsonData.destinationLanguage,
                        destinationText: decodedDestination
                    )
                )
            }
            catch {
                print("Error: \(error)")
            }
        }.resume()
    }
}


enum Languages: String, CaseIterable {
    case afrikaans = "af"
    case albanian = "sq"
    case amharic = "am"
    case arabic = "ar"
    case armenian = "hy"
    case azerbaijani = "az"
    case basque = "eu"
    case belarusian = "be"
    case bengali = "bn"
    case bosnian = "bs"
    case bulgarian = "bg"
    case catalan = "ca"
    case cebuano = "ce"
    case chichewa = "ny"
    case chineseCh = "zh-cn"
    case chineseTw = "zh-tw"
    case corsican = "co"
    case croatian = "hr"
    case czech = "cs"
    case danish = "da"
    case dutch = "nl"
    case english = "en"
    case esperanto = "eo"
    case estonian = "et"
    case filipino = "tl"
    case finnish = "fi"
    case french = "fr"
    case frisian = "fy"
    case galician = "gl"
    case georgian = "ka"
    case german = "de"
    case greek = "el"
    case gujarati = "gu"
    case haitian = "ht"
    case hausa, hawaiian = "ha"
    case hebrewIw = "iw"
    case hebrewHe = "he"
    case hindi = "hi"
    case hmong = "hmn"
    case hungarian = "hu"
    case icelandic = "is"
    case igbo = "ig"
    case indonesian = "id"
    case irish = "ga"
    case italian = "it"
    case japanese = "ja"
    case javanese = "jw"
    case kannada = "kn"
    case kazakh = "kk"
    case khmer = "km"
    case korean = "ko"
    case kurdish = "ku"
    case kyrgyz = "ky"
    case lao = "lo"
    case latin = "la"
    case latvian = "lv"
    case lithuanian = "lt"
    case luxembourgish = "lb"
    case macedonian = "mk"
    case malagasy = "mg"
    case malay = "ms"
    case malayalam = "ml"
    case maltese = "mt"
    case maori = "mi"
    case marathi = "mr"
    case mongolian = "mn"
    case myanmar = "my"
    case nepali = "ne"
    case norwegian = "no"
    case odia = "or"
    case pashto = "ps"
    case persian = "fa"
    case polish = "pl"
    case portuguese = "pt"
    case punjabi = "pa"
    case romanian = "ro"
    case russian = "ru"
    case samoan = "sm"
    case scots = "gd"
    case serbian = "sr"
    case sesotho = "st"
    case shona = "sn"
    case sindhi = "sd"
    case sinhala = "si"
    case slovak = "sk"
    case slovenian = "sl"
    case somali = "so"
    case spanish = "es"
    case sundanese = "su"
    case swahili = "sw"
    case swedish = "sv"
    case tajik = "tg"
    case tamil = "ta"
    case telugu = "te"
    case thai = "th"
    case turkish = "tr"
    case ukrainian = "uk"
    case urdu = "ur"
    case uyghur = "ug"
    case uzbek = "uz"
    case vietnamese = "vi"
    case welsh = "cy"
    case xhosa = "xh"
    case yiddish = "yi"
    case yoruba = "yo"
    case zulu = "zu"
}


