//
//  ViewController.swift
//  TranslateApp
//
//  Created by Andrei Kovryzhenko on 03.09.2025.
//

import UIKit

class MainViewController: UIViewController {
    //MARK: - Properties
    private let viewModel = MainViewModel.shared
    
    //MARK: - UI Components
    private let firstLanguageButton = UIButton()
    private let secondLanguageButton = UIButton()
    private let firstField = TranslateField(type: .inputText)
    private let secondField = TranslateField(type: .translateText)
    private let swapButton = UIButton()
    private let copyButton = UIButton()
    private let clearButton = UIButton()
    private lazy var loader = UIActivityIndicatorView(style: .large)
    
    //MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemGray6
        setupLayout()
    }
    //MARK: - Methods
    private func showTranslateResult() {
        let sourceLanguage = String(describing: viewModel.sourceLanguage).capitalized
        DispatchQueue.main.async {
            self.firstLanguageButton.setTitle(sourceLanguage, for: .normal)
            self.secondField.text = self.viewModel.translationResponse?.destinationText.capitalized
        }
    }
    private func fetchTranslate(_ text: String) {
        loader.isHidden = false
        loader.startAnimating()
        viewModel.translate(text, to: viewModel.destinationLanguage) { [weak self] in
            self?.showTranslateResult()
            
            DispatchQueue.main.async {
                self?.loader.isHidden = true
                self?.loader.stopAnimating()
            }
        }
    }
    @objc private func showLanguagesList(_ sender: UIButton) {
        let type: PopupType = sender == firstLanguageButton ? .source : .destination
        let newVC = LanguagesPopupViewController(languages: viewModel.allLanguages, type: type)
        newVC.modalPresentationStyle = .popover
        newVC.preferredContentSize = CGSize(width: view.frame.width * 0.8, height: view.frame.height * 0.8)
        newVC.popoverPresentationController?.sourceView = sender
        newVC.popoverPresentationController?.permittedArrowDirections = .up
        newVC.popoverPresentationController?.delegate = self
        newVC.delegate = self
        present(newVC, animated: true)
    }
    @objc private func swapLanguages() {
        viewModel.swapLanguages()
        let firstTitle = String(describing: viewModel.sourceLanguage).capitalized
        let secondTitle = String(describing: viewModel.destinationLanguage).capitalized
        
        firstLanguageButton.setTitle(firstTitle, for: .normal)
        secondLanguageButton.setTitle(secondTitle, for: .normal)
        DispatchQueue.main.async {
            self.firstField.text = self.viewModel.sourceText
            self.secondField.text = self.viewModel.destinationText
        }
    }
    @objc private func clearText() {
        viewModel.clearText()
        DispatchQueue.main.async {
            self.firstField.text = nil
            self.secondField.text = nil
        }
    }
    private func showNotification() {
        let label = UILabel()
        view.addSubview(label)
        label.text = "copied"
        label.layer.cornerRadius = 12.5
        label.layer.backgroundColor = UIColor.black.withAlphaComponent(0.05).cgColor
        label.textColor = .black
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: secondField.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: secondField.centerYAnchor),
            label.widthAnchor.constraint(equalToConstant: 70),
            label.heightAnchor.constraint(equalToConstant: 25)
        ])
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            label.removeFromSuperview()
        }
    }
    @objc private func copyText() {
        UIPasteboard.general.string = viewModel.destinationText
        showNotification()
    }
    
    //MARK: - Setup Layout
    private func setupLayout() {
        setupFirstField()
        setupSecondField()
        setupFirstLanguageButton()
        setupSecondLanguageButton()
        setupSwapButton()
        setupClearButton()
        setupCopyButton()
        setupLoaderView()
    }
    private func setupFirstField() {
        view.addSubview(firstField)
        firstField.delegate = self
        firstField.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            firstField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: view.frame.height / 6),
            firstField.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 6),
            firstField.trailingAnchor.constraint(equalTo: view.centerXAnchor, constant: -2),
            firstField.heightAnchor.constraint(equalToConstant: 100)
        ])
    }
    private func setupSecondField() {
        view.addSubview(secondField)
        secondField.delegate = self
        secondField.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            secondField.topAnchor.constraint(equalTo: firstField.topAnchor),
            secondField.leadingAnchor.constraint(equalTo: view.centerXAnchor, constant: 2),
            secondField.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -6),
            secondField.heightAnchor.constraint(equalToConstant: 100)
        ])
    }
    private func setupFirstLanguageButton() {
        view.addSubview(firstLanguageButton)
        firstLanguageButton.layer.borderColor = UIColor.systemGray2.cgColor
        firstLanguageButton.layer.borderWidth = 1
        firstLanguageButton.layer.cornerRadius = 20
        firstLanguageButton.setTitle("Russian", for: .normal)
        firstLanguageButton.setTitleColor(.black, for: .normal)
        firstLanguageButton.addTarget(self, action: #selector(showLanguagesList), for: .touchUpInside)
        firstLanguageButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            firstLanguageButton.bottomAnchor.constraint(equalTo: firstField.topAnchor, constant: -6),
            firstLanguageButton.centerXAnchor.constraint(equalTo: firstField.centerXAnchor),
            firstLanguageButton.widthAnchor.constraint(equalToConstant: view.frame.width / 5),
            firstLanguageButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    private func setupSecondLanguageButton() {
        view.addSubview(secondLanguageButton)
        secondLanguageButton.layer.borderColor = UIColor.systemGray2.cgColor
        secondLanguageButton.layer.borderWidth = 1
        secondLanguageButton.layer.cornerRadius = 20
        secondLanguageButton.setTitle("English", for: .normal)
        secondLanguageButton.setTitleColor(.black, for: .normal)
        secondLanguageButton.addTarget(self, action: #selector(showLanguagesList), for: .touchUpInside)
        secondLanguageButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            secondLanguageButton.bottomAnchor.constraint(equalTo: secondField.topAnchor, constant: -6),
            secondLanguageButton.centerXAnchor.constraint(equalTo: secondField.centerXAnchor),
            secondLanguageButton.widthAnchor.constraint(equalToConstant: view.frame.width / 5),
            secondLanguageButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    private func setupSwapButton() {
        view.addSubview(swapButton)
        swapButton.backgroundColor = .systemGray6
        swapButton.layer.borderColor = UIColor.systemGray2.cgColor
        swapButton.layer.borderWidth = 1
        let image = UIImage(systemName: "repeat")?.withTintColor(.black, renderingMode: .alwaysOriginal)
        swapButton.setImage(image, for: .normal)
        swapButton.layer.cornerRadius = 20
        swapButton.addTarget(self, action: #selector(swapLanguages), for: .touchUpInside)
        swapButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            swapButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            swapButton.centerYAnchor.constraint(equalTo: firstField.centerYAnchor),
            swapButton.widthAnchor.constraint(equalToConstant: 40),
            swapButton.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    private func setupClearButton() {
        view.addSubview(clearButton)
        let image = UIImage(systemName: "trash")?.withTintColor(.black, renderingMode: .alwaysOriginal)
        clearButton.setImage(image, for: .normal)
        clearButton.layer.cornerRadius = 30
        clearButton.layer.borderColor = UIColor.systemGray2.cgColor
        clearButton.layer.borderWidth = 1
        clearButton.addTarget(self, action: #selector(clearText), for: .touchUpInside)
        clearButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            clearButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            clearButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant:  -20),
            clearButton.widthAnchor.constraint(equalToConstant: 60),
            clearButton.heightAnchor.constraint(equalToConstant: 60)
        ])
    }
    private func setupCopyButton() {
        view.addSubview(copyButton)
        copyButton.backgroundColor = .systemGray6
        copyButton.layer.borderColor = UIColor.systemGray2.cgColor
        copyButton.layer.borderWidth = 1
        let image = UIImage(systemName: "list.clipboard")?.withTintColor(.black, renderingMode: .alwaysOriginal)
        copyButton.setImage(image, for: .normal)
        copyButton.layer.cornerRadius = 16
        copyButton.addTarget(self, action: #selector(copyText), for: .touchUpInside)
        copyButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            copyButton.topAnchor.constraint(equalTo: secondField.topAnchor, constant: 6),
            copyButton.trailingAnchor.constraint(equalTo: secondField.trailingAnchor, constant: -6),
            copyButton.widthAnchor.constraint(equalToConstant: 32),
            copyButton.heightAnchor.constraint(equalToConstant: 32)
        ])
    }
    private func setupLoaderView() {
        view.addSubview(loader)
        loader.isHidden = true
        loader.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            loader.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loader.centerYAnchor.constraint(equalTo: firstField.bottomAnchor)
        ])
    }
}

//MARK: - TextView Delegate
extension MainViewController: UITextViewDelegate {
    func textViewDidChange(_ textView: UITextView) {
        let tv = textView as! TranslateField
        tv.isNeededPlaceholder()
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        
    }
    func textViewShouldEndEditing(_ textView: UITextView) -> Bool {
        guard let text = textView.text else { return false }
        fetchTranslate(text)
        
        return true
    }
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        if text == "\n" {
            textView.resignFirstResponder()
            return false
        }
        return true
    }
}

//MARK: - LanguagesPopupViewController Delegate
extension MainViewController: LanguagesPopupViewControllerDelegate {
    func didSelectLanguage(_ language: Languages, _ type: PopupType) {
        let title = String(describing: language).capitalized
        switch type {
        case .source:
            viewModel.setSourceLanguage(language)
            firstLanguageButton.setTitle(title, for: .normal)
        case .destination:
            viewModel.setDestinationLanguage(language)
            secondLanguageButton.setTitle(title, for: .normal)
            let text = viewModel.destinationText
            guard !secondField.text.isEmpty else { return }
            fetchTranslate(text)
        }
    }
}

// MARK: - PopoverPresentationController Delegate
extension MainViewController: UIPopoverPresentationControllerDelegate {
    func adaptivePresentationStyle(for controller: UIPresentationController) -> UIModalPresentationStyle {
        return .none
    }
}
