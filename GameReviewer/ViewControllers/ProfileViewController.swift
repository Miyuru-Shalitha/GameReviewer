//
//  ProfileViewController.swift
//  GameReviewer
//

import UIKit

class ProfileViewController: UIViewController {
    
    private let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()
    
    private let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let avatarView: UIView = {
        let view = UIView()
        view.backgroundColor = ThemeManager.Colors.inputBackground
        view.layer.cornerRadius = 60
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let avatarIcon: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "person.fill")
        iv.tintColor = ThemeManager.Colors.primary
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let usernameCard: InfoCardView = {
        let card = InfoCardView()
        card.configure(label: "USERNAME", value: "")
        card.translatesAutoresizingMaskIntoConstraints = false
        return card
    }()
    
    private let emailCard: InfoCardView = {
        let card = InfoCardView()
        card.configure(label: "EMAIL", value: "")
        card.translatesAutoresizingMaskIntoConstraints = false
        return card
    }()
    
    private let memberSinceCard: InfoCardView = {
        let card = InfoCardView()
        card.configure(label: "MEMBER SINCE", value: "")
        card.translatesAutoresizingMaskIntoConstraints = false
        return card
    }()
    
    private let appearanceLabel: UILabel = {
        let label = UILabel()
        label.text = "Appearance"
        label.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        label.textColor = ThemeManager.Colors.text
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let darkModeCard: UIView = {
        let view = UIView()
        view.backgroundColor = ThemeManager.Colors.cardBackground
        view.layer.cornerRadius = 12
        view.layer.borderWidth = 1
        view.layer.borderColor = ThemeManager.Colors.border.cgColor
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let darkModeIcon: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "moon.fill")
        iv.tintColor = ThemeManager.Colors.text
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let darkModeLabel: UILabel = {
        let label = UILabel()
        label.text = "Dark Mode"
        label.font = UIFont.systemFont(ofSize: 17, weight: .medium)
        label.textColor = ThemeManager.Colors.text
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let darkModeSwitch: UISwitch = {
        let toggle = UISwitch()
        toggle.onTintColor = UIColor(red: 52/255, green: 199/255, blue: 89/255, alpha: 1.0)
        toggle.translatesAutoresizingMaskIntoConstraints = false
        return toggle
    }()
    
    private let logoutButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Logout", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        button.setTitleColor(ThemeManager.Colors.destructive, for: .normal)
        button.backgroundColor = .white
        button.layer.cornerRadius = 10
        button.layer.borderWidth = 2
        button.layer.borderColor = ThemeManager.Colors.destructive.cgColor
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        configureWithUser()
    }
    
    // MARK: - Setup
    
    private func setupView() {
        view.backgroundColor = ThemeManager.Colors.background
        title = "Profile"
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        avatarView.addSubview(avatarIcon)
        
        contentView.addSubview(avatarView)
        contentView.addSubview(usernameCard)
        contentView.addSubview(emailCard)
        contentView.addSubview(memberSinceCard)
        contentView.addSubview(appearanceLabel)
        contentView.addSubview(darkModeCard)
        contentView.addSubview(logoutButton)
        
        darkModeCard.addSubview(darkModeIcon)
        darkModeCard.addSubview(darkModeLabel)
        darkModeCard.addSubview(darkModeSwitch)
        
        darkModeSwitch.addTarget(self, action: #selector(darkModeToggled), for: .valueChanged)
        logoutButton.addTarget(self, action: #selector(logoutTapped), for: .touchUpInside)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            avatarView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            avatarView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            avatarView.widthAnchor.constraint(equalToConstant: 120),
            avatarView.heightAnchor.constraint(equalToConstant: 120),
            
            avatarIcon.centerXAnchor.constraint(equalTo: avatarView.centerXAnchor),
            avatarIcon.centerYAnchor.constraint(equalTo: avatarView.centerYAnchor),
            avatarIcon.widthAnchor.constraint(equalToConstant: 60),
            avatarIcon.heightAnchor.constraint(equalToConstant: 60),
            
            usernameCard.topAnchor.constraint(equalTo: avatarView.bottomAnchor, constant: 40),
            usernameCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            usernameCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            
            emailCard.topAnchor.constraint(equalTo: usernameCard.bottomAnchor, constant: 12),
            emailCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            emailCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            
            memberSinceCard.topAnchor.constraint(equalTo: emailCard.bottomAnchor, constant: 12),
            memberSinceCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            memberSinceCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            
            appearanceLabel.topAnchor.constraint(equalTo: memberSinceCard.bottomAnchor, constant: 32),
            appearanceLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            
            darkModeCard.topAnchor.constraint(equalTo: appearanceLabel.bottomAnchor, constant: 16),
            darkModeCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            darkModeCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            darkModeCard.heightAnchor.constraint(equalToConstant: 60),
            
            darkModeIcon.leadingAnchor.constraint(equalTo: darkModeCard.leadingAnchor, constant: 16),
            darkModeIcon.centerYAnchor.constraint(equalTo: darkModeCard.centerYAnchor),
            darkModeIcon.widthAnchor.constraint(equalToConstant: 24),
            darkModeIcon.heightAnchor.constraint(equalToConstant: 24),
            
            darkModeLabel.leadingAnchor.constraint(equalTo: darkModeIcon.trailingAnchor, constant: 12),
            darkModeLabel.centerYAnchor.constraint(equalTo: darkModeCard.centerYAnchor),
            
            darkModeSwitch.trailingAnchor.constraint(equalTo: darkModeCard.trailingAnchor, constant: -16),
            darkModeSwitch.centerYAnchor.constraint(equalTo: darkModeCard.centerYAnchor),
            
            logoutButton.topAnchor.constraint(equalTo: darkModeCard.bottomAnchor, constant: 32),
            logoutButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            logoutButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            logoutButton.heightAnchor.constraint(equalToConstant: 50),
            logoutButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40)
        ])
    }
    
    private func configureWithUser() {
        guard let user = AuthService.shared.currentUser else { return }
        
        usernameCard.configure(label: "USERNAME", value: user.username)
        emailCard.configure(label: "EMAIL", value: user.email)
        memberSinceCard.configure(label: "MEMBER SINCE", value: user.formattedCreatedDate)
        
        darkModeSwitch.isOn = ThemeManager.shared.isDarkMode
    }
    
    // MARK: - Actions
    
    @objc private func darkModeToggled() {
        ThemeManager.shared.toggleTheme()
    }
    
    @objc private func logoutTapped() {
        let alert = UIAlertController(title: "Logout", message: "Are you sure you want to logout?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Logout", style: .destructive) { [weak self] _ in
            AuthService.shared.logout { result in
                DispatchQueue.main.async {
                    if let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate {
                        sceneDelegate.switchToAuthInterface()
                    }
                }
            }
        })
        present(alert, animated: true)
    }
}

// MARK: - InfoCardView

class InfoCardView: UIView {
    private let labelLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        label.textColor = ThemeManager.Colors.textSecondary
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let valueLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 17, weight: .medium)
        label.textColor = ThemeManager.Colors.text
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    private func setupView() {
        backgroundColor = ThemeManager.Colors.cardBackground
        layer.cornerRadius = 12
        layer.borderWidth = 1
        layer.borderColor = ThemeManager.Colors.border.cgColor
        
        addSubview(labelLabel)
        addSubview(valueLabel)
        
        NSLayoutConstraint.activate([
            labelLabel.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            labelLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            labelLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            valueLabel.topAnchor.constraint(equalTo: labelLabel.bottomAnchor, constant: 6),
            valueLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            valueLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            valueLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16)
        ])
    }
    
    func configure(label: String, value: String) {
        labelLabel.text = label
        valueLabel.text = value
    }
}
