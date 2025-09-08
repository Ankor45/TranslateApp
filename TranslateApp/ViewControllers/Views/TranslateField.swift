//
//  TranslateField.swift
//  TranslateApp
//
//  Created by Andrei Kovryzhenko on 06.09.2025.
//

import UIKit

class TranslateField: UITextView {
    private var type: FieldType {
        didSet {
            placeholderLabel.text = type.rawValue
        }
    }
    override var text: String! {
        didSet {
            isNeededPlaceholder()
        }
    }
    private var placeholderLabel = UILabel()
    //MARK: - Lifecycle
    init(type: FieldType) {
        self.type = type
        super.init(frame: .zero, textContainer: nil)
        
        setupLayout()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: - Methods
    func isNeededPlaceholder() {
        if !self.text.isEmpty {
            placeholderLabel.isHidden = true
        } else {
            placeholderLabel.isHidden = false
        }
    }
    
    //MARK: - Setup Layout
    private func setupLayout() {
        setupTextView()
        setupPlaceholderLabel()
    }
    private func setupTextView() {
        self.layer.cornerRadius = 20
        self.backgroundColor = .systemGray6
        self.layer.borderColor = UIColor.systemGray2.cgColor
        self.layer.borderWidth = 1
        self.font = .systemFont(ofSize: 14)
        self.tintColor = .black
        self.textContainerInset = .init(top: 6, left: 6, bottom: 6, right: 6)
    }
    private func setupPlaceholderLabel() {
        self.addSubview(placeholderLabel)
        placeholderLabel.text = type.rawValue
        placeholderLabel.font = .boldSystemFont(ofSize: 16)
        placeholderLabel.textColor = .systemGray4
        placeholderLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            placeholderLabel.topAnchor.constraint(equalTo: self.topAnchor, constant: self.textContainerInset.top),
            placeholderLabel.leftAnchor.constraint(equalTo: self.textInputView.leftAnchor, constant: self.textContainerInset.left+2)
        ])
    }
}

extension TranslateField {
    enum FieldType: String {
        case inputText = "Input text"
        case translateText = "Translate text"
    }
}
