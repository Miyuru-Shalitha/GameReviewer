//
//  AddReviewView.swift
//  GameReviewer
//

import UIKit

protocol AddReviewViewDelegate: AnyObject {
    func addReviewView(_ view: AddReviewView, didSubmitRating rating: Double, comment: String)
}

class AddReviewView: UIView {
    
    weak var delegate: AddReviewViewDelegate?
    
    private var selectedRating: Double = 0
    
    private let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = ThemeManager.Colors.background
        view.layer.cornerRadius = 20
        view.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let headerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Write Review"
        label.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        label.textColor = ThemeManager.Colors.text
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let cancelButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Cancel", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 17)
        button.setTitleColor(ThemeManager.Colors.textSecondary, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let submitButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Submit", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        button.setTitleColor(ThemeManager.Colors.primary, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let gameNameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        label.textColor = ThemeManager.Colors.text
        label.textAlignment = .center
        label.numberOfLines = 2
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let ratingLabel: UILabel = {
        let label = UILabel()
        label.text = "YOUR RATING"
        label.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        label.textColor = ThemeManager.Colors.textSecondary
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let starsStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 8
        stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private let ratingValueLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textColor = ThemeManager.Colors.text
        label.textAlignment = .center
        label.isHidden = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let commentLabel: UILabel = {
        let label = UILabel()
        label.text = "YOUR REVIEW"
        label.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        label.textColor = ThemeManager.Colors.textSecondary
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let commentTextView: UITextView = {
        let tv = UITextView()
        tv.font = UIFont.systemFont(ofSize: 17)
        tv.textColor = ThemeManager.Colors.text
        tv.backgroundColor = ThemeManager.Colors.inputBackground
        tv.layer.cornerRadius = 10
        tv.textContainerInset = UIEdgeInsets(top: 16, left: 12, bottom: 16, right: 12)
        tv.translatesAutoresizingMaskIntoConstraints = false
        return tv
    }()
    
    private var starButtons: [UIButton] = []
    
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
        backgroundColor = UIColor.black.withAlphaComponent(0.5)
        
        addSubview(containerView)
        containerView.addSubview(headerView)
        headerView.addSubview(cancelButton)
        headerView.addSubview(titleLabel)
        headerView.addSubview(submitButton)
        
        containerView.addSubview(gameNameLabel)
        containerView.addSubview(ratingLabel)
        containerView.addSubview(starsStackView)
        containerView.addSubview(ratingValueLabel)
        containerView.addSubview(commentLabel)
        containerView.addSubview(commentTextView)
        
        // Create star buttons
        for i in 1...5 {
            let button = UIButton(type: .system)
            button.tag = i
            button.setImage(UIImage(systemName: "star"), for: .normal)
            button.setImage(UIImage(systemName: "star.fill"), for: .selected)
            button.tintColor = ThemeManager.Colors.textSecondary
            button.addTarget(self, action: #selector(starTapped(_:)), for: .touchUpInside)
            starButtons.append(button)
            starsStackView.addArrangedSubview(button)
        }
        
        cancelButton.addTarget(self, action: #selector(cancelTapped), for: .touchUpInside)
        submitButton.addTarget(self, action: #selector(submitTapped), for: .touchUpInside)
        
        NSLayoutConstraint.activate([
            containerView.leadingAnchor.constraint(equalTo: leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: bottomAnchor),
            containerView.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.9),
            
            headerView.topAnchor.constraint(equalTo: containerView.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 60),
            
            cancelButton.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 16),
            cancelButton.centerYAnchor.constraint(equalTo: headerView.centerYAnchor),
            
            titleLabel.centerXAnchor.constraint(equalTo: headerView.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: headerView.centerYAnchor),
            
            submitButton.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -16),
            submitButton.centerYAnchor.constraint(equalTo: headerView.centerYAnchor),
            
            gameNameLabel.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: 20),
            gameNameLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            gameNameLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
            
            ratingLabel.topAnchor.constraint(equalTo: gameNameLabel.bottomAnchor, constant: 24),
            ratingLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            
            starsStackView.topAnchor.constraint(equalTo: ratingLabel.bottomAnchor, constant: 12),
            starsStackView.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            starsStackView.heightAnchor.constraint(equalToConstant: 40),
            
            ratingValueLabel.topAnchor.constraint(equalTo: starsStackView.bottomAnchor, constant: 12),
            ratingValueLabel.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            
            commentLabel.topAnchor.constraint(equalTo: ratingValueLabel.bottomAnchor, constant: 32),
            commentLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            
            commentTextView.topAnchor.constraint(equalTo: commentLabel.bottomAnchor, constant: 12),
            commentTextView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            commentTextView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
            commentTextView.heightAnchor.constraint(equalToConstant: 150)
        ])
    }
    
    // MARK: - Actions
    
    @objc private func starTapped(_ sender: UIButton) {
        selectedRating = Double(sender.tag)
        updateStars()
        ratingValueLabel.text = "\(Int(selectedRating)).0"
        ratingValueLabel.isHidden = false
    }
    
    private func updateStars() {
        for (index, button) in starButtons.enumerated() {
            if Double(index + 1) <= selectedRating {
                button.isSelected = true
                button.tintColor = ThemeManager.Colors.star
            } else {
                button.isSelected = false
                button.tintColor = ThemeManager.Colors.textSecondary
            }
        }
    }
    
    @objc private func cancelTapped() {
        removeFromSuperview()
    }
    
    @objc private func submitTapped() {
        guard selectedRating > 0 else {
            showAlert(message: "Please select a rating")
            return
        }
        
        guard !commentTextView.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            showAlert(message: "Please write a review")
            return
        }
        
        delegate?.addReviewView(self, didSubmitRating: selectedRating, comment: commentTextView.text)
        removeFromSuperview()
    }
    
    private func showAlert(message: String) {
        // This would normally show an alert, but for simplicity we'll just print
        print("Alert: \(message)")
    }
    
    // MARK: - Public Methods
    
    func configure(gameName: String) {
        gameNameLabel.text = gameName
    }
}
