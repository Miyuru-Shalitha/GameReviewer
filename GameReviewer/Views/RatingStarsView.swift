//
//  RatingStarsView.swift
//  GameReviewer
//

import UIKit

class RatingStarsView: UIView {
    
    private var starImageViews: [UIImageView] = []
    private let maxStars = 5
    private let starSize: CGFloat
    
    var rating: Double = 0 {
        didSet {
            updateStars()
        }
    }
    
    // MARK: - Initialization
    
    init(size: CGFloat = 16) {
        self.starSize = size
        super.init(frame: .zero)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        self.starSize = 16
        super.init(coder: coder)
        setupView()
    }
    
    // MARK: - Setup
    
    private func setupView() {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.spacing = 2
        stackView.distribution = .fillEqually
        stackView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: topAnchor),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
        
        for _ in 0..<maxStars {
            let imageView = UIImageView()
            imageView.contentMode = .scaleAspectFit
            imageView.tintColor = ThemeManager.Colors.star
            imageView.translatesAutoresizingMaskIntoConstraints = false
            imageView.widthAnchor.constraint(equalToConstant: starSize).isActive = true
            imageView.heightAnchor.constraint(equalToConstant: starSize).isActive = true
            starImageViews.append(imageView)
            stackView.addArrangedSubview(imageView)
        }
        
        updateStars()
    }
    
    // MARK: - Update
    
    private func updateStars() {
        for (index, imageView) in starImageViews.enumerated() {
            let starNumber = Double(index + 1)
            
            if rating >= starNumber {
                imageView.image = UIImage(systemName: "star.fill")
            } else if rating >= starNumber - 0.5 {
                imageView.image = UIImage(systemName: "star.leadinghalf.filled")
            } else {
                imageView.image = UIImage(systemName: "star")
            }
        }
    }
}
