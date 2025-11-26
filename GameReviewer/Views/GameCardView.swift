//
//  GameCardView.swift
//  GameReviewer
//

import UIKit

class GameCardView: UIView {
    
    private let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.backgroundColor = UIColor(white: 0.94, alpha: 1.0)
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let infoContainer: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 15, weight: .semibold)
        label.textColor = ThemeManager.Colors.text
        label.numberOfLines = 1
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let ratingStarsView: RatingStarsView = {
        let view = RatingStarsView(size: 14)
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
        backgroundColor = .clear
        layer.cornerRadius = 12
        layer.masksToBounds = false
        
        // iOS-style shadow
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 2)
        layer.shadowOpacity = 0.12
        layer.shadowRadius = 12
        
        addSubview(imageView)
        addSubview(infoContainer)
        infoContainer.addSubview(titleLabel)
        infoContainer.addSubview(ratingStarsView)
        
        infoContainer.backgroundColor = ThemeManager.Colors.cardBackground
        infoContainer.layer.cornerRadius = 12
        infoContainer.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        
        NSLayoutConstraint.activate([
            // Image view
            imageView.topAnchor.constraint(equalTo: topAnchor),
            imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            imageView.heightAnchor.constraint(equalTo: imageView.widthAnchor, multiplier: 1.43), // 0.7 aspect ratio inverted
            
            // Info container
            infoContainer.topAnchor.constraint(equalTo: imageView.bottomAnchor),
            infoContainer.leadingAnchor.constraint(equalTo: leadingAnchor),
            infoContainer.trailingAnchor.constraint(equalTo: trailingAnchor),
            infoContainer.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            // Title label
            titleLabel.topAnchor.constraint(equalTo: infoContainer.topAnchor, constant: 8),
            titleLabel.leadingAnchor.constraint(equalTo: infoContainer.leadingAnchor, constant: 8),
            titleLabel.trailingAnchor.constraint(equalTo: infoContainer.trailingAnchor, constant: -8),
            
            // Rating stars
            ratingStarsView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            ratingStarsView.leadingAnchor.constraint(equalTo: infoContainer.leadingAnchor, constant: 8),
            ratingStarsView.bottomAnchor.constraint(equalTo: infoContainer.bottomAnchor, constant: -8),
        ])
        
        imageView.layer.cornerRadius = 12
        imageView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
    }
    
    // MARK: - Configuration
    
    func configure(with game: Game) {
        titleLabel.text = game.title
        ratingStarsView.rating = game.rating
        
        // Load image
        if let url = URL(string: game.thumbnail) {
            URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
                guard let data = data, let image = UIImage(data: data) else { return }
                DispatchQueue.main.async {
                    self?.imageView.image = image
                }
            }.resume()
        }
    }
    
    // MARK: - Animation
    
    func animatePress() {
        UIView.animate(withDuration: 0.1, delay: 0, options: [.curveEaseInOut], animations: {
            self.transform = CGAffineTransform(scaleX: 0.96, y: 0.96)
        })
    }
    
    func animateRelease() {
        UIView.animate(withDuration: 0.1, delay: 0, options: [.curveEaseInOut], animations: {
            self.transform = .identity
        })
    }
}
