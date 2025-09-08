//
//  LanguagesPopupViewController.swift
//  TranslateApp
//
//  Created by Andrei Kovryzhenko on 08.09.2025.
//

import UIKit

enum PopupType {
    case source
    case destination
}

protocol LanguagesPopupViewControllerDelegate: AnyObject {
    func didSelectLanguage(_ language: Languages,_ type: PopupType)
}

class LanguagesPopupViewController: UIViewController {
    //MARK: - Properties
    let languages: [Languages]
    let type: PopupType
    weak var delegate: LanguagesPopupViewControllerDelegate?
   
    //MARK: - UI Components
    lazy var collectionView: UICollectionView = {
        var layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.itemSize = .init(width: view.frame.width / 6, height: 40)
        layout.minimumLineSpacing = 6
        layout.minimumInteritemSpacing = 6
        let collection = UICollectionView(frame: .zero, collectionViewLayout: layout)
        return collection
    }()
    
    //MARK: - Lifecycle
    init(languages: [Languages], type: PopupType) {
        self.languages = languages
        self.type = type
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupCollectiontView()
    }
    //MARK: - Methods
    private func buttonPressed(_ language: Languages) {
        delegate?.didSelectLanguage(language, type)
        dismiss(animated: true)
    }
    
    //MARK: - Setup Layout
    private func setupCollectiontView() {
        view.addSubview(collectionView)
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(LanguageCollectionViewCell.self, forCellWithReuseIdentifier: LanguageCollectionViewCell.identifier)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.topAnchor, constant: 4),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 4),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -4),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -4)
        ])
    }
}

//MARK: - CollectionView Delegate and DataSource
extension LanguagesPopupViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        languages.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: LanguageCollectionViewCell.identifier, for: indexPath) as! LanguageCollectionViewCell
        let language = languages[indexPath.row]
        cell.configure(with: language)
        
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let language = languages[indexPath.row]
        buttonPressed(language)
    }
}
