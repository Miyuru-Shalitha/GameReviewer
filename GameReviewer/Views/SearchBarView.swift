//
//  SearchBarView.swift
//  GameReviewer
//

import UIKit

protocol SearchBarViewDelegate: AnyObject {
    func searchBarView(_ searchBar: SearchBarView, didChangeText text: String)
}

class SearchBarView: UIView {
    
    weak var delegate: SearchBarViewDelegate?
    
    private let searchIconImageView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "magnifyingglass")
        iv.tintColor = ThemeManager.Colors.textSecondary
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let textField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Search games"
        tf.font = UIFont.systemFont(ofSize: 17)
        tf.textColor = ThemeManager.Colors.text
        tf.returnKeyType = .search
        tf.clearButtonMode = .whileEditing
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()
    
    private let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = ThemeManager.Colors.inputBackground
        view.layer.cornerRadius = 10
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // MARK: - Initialization
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    // MARK: - Setup
    
    private func setupView() {
        addSubview(containerView)
        containerView.addSubview(searchIconImageView)
        containerView.addSubview(textField)
        
        textField.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
        
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            containerView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            containerView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            containerView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -8),
            containerView.heightAnchor.constraint(equalToConstant: 44),
            
            searchIconImageView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 12),
            searchIconImageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            searchIconImageView.widthAnchor.constraint(equalToConstant: 20),
            searchIconImageView.heightAnchor.constraint(equalToConstant: 20),
            
            textField.leadingAnchor.constraint(equalTo: searchIconImageView.trailingAnchor, constant: 8),
            textField.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),
            textField.centerYAnchor.constraint(equalTo: containerView.centerYAnchor)
        ])
    }
    
    // MARK: - Actions
    
    @objc private func textFieldDidChange() {
        delegate?.searchBarView(self, didChangeText: textField.text ?? "")
    }
    
    // MARK: - Public Methods
    
    var text: String {
        get { textField.text ?? "" }
        set { textField.text = newValue }
    }
}
