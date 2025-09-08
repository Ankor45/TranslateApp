//
//  LanguageCollectionViewCell.swift
//  TranslateApp
//
//  Created by Andrei Kovryzhenko on 08.09.2025.
//

import UIKit

class LanguageCollectionViewCell: UICollectionViewCell {
    //MARK: - Properties
    static let identifier = "LanguageCollectionViewCell"
    
    //MARK: - UI Components
    private let languageLabel = UILabel()
    
    //MARK: - Lifecycle
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCell()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override func prepareForReuse() {
        super.prepareForReuse()
        languageLabel.text = nil
    }
    
    //MARK: - Methods
    func configure(with language: Languages) {
        languageLabel.text = String(describing: language).capitalized
    }
    
    //MARK: - Setup Layout
    private func setupCell() {
        contentView.backgroundColor = .clear
        contentView.layer.borderColor = UIColor.systemGray2.cgColor
        contentView.layer.borderWidth = 1
        contentView.layer.cornerRadius = 20
        setupIngredientLabel()
    }
    private func setupIngredientLabel() {
        contentView.addSubview(languageLabel)
        languageLabel.font = .systemFont(ofSize: 18)
        languageLabel.textColor = .black
        languageLabel.textAlignment = .center
        languageLabel.numberOfLines = .zero
        languageLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            languageLabel.topAnchor.constraint(equalTo: contentView.topAnchor),
            languageLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            languageLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 3),
            languageLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -3)
        ])
    }
}
