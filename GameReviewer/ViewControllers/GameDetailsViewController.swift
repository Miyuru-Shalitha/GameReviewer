//
//  GameDetailsViewController.swift
//  GameReviewer
//

import UIKit

class GameDetailsViewController: UIViewController {
    
    private let game: Game
    private var reviews: [Review] = []
    private var currentSlideIndex = 0
    private var autoScrollTimer: Timer?
    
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
    
    private let slideshowCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.isPagingEnabled = true
        cv.showsHorizontalScrollIndicator = false
        cv.backgroundColor = .black
        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.register(SlideCell.self, forCellWithReuseIdentifier: "SlideCell")
        return cv
    }()
    
    private let pageControl: UIPageControl = {
        let pc = UIPageControl()
        pc.currentPageIndicatorTintColor = .white
        pc.pageIndicatorTintColor = UIColor.white.withAlphaComponent(0.4)
        pc.translatesAutoresizingMaskIntoConstraints = false
        return pc
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        label.textColor = ThemeManager.Colors.text
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let ratingStarsView: RatingStarsView = {
        let view = RatingStarsView(size: 20)
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let ratingLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        label.textColor = ThemeManager.Colors.text
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16)
        label.textColor = ThemeManager.Colors.text
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let reviewsHeaderLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        label.textColor = ThemeManager.Colors.text
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let writeReviewButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Write Review", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 15, weight: .semibold)
        button.setTitleColor(ThemeManager.Colors.primary, for: .normal)
        button.backgroundColor = ThemeManager.Colors.inputBackground
        button.layer.cornerRadius = 8
        button.contentEdgeInsets = UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let reviewsStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    // MARK: - Initialization
    
    init(game: Game) {
        self.game = game
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    deinit {
        autoScrollTimer?.invalidate()
    }
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        configureWithGame()
        fetchReviews()
        startAutoScroll()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        autoScrollTimer?.invalidate()
    }
    
    // MARK: - Setup
    
    private func setupView() {
        view.backgroundColor = ThemeManager.Colors.background
        title = game.title
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        contentView.addSubview(slideshowCollectionView)
        contentView.addSubview(pageControl)
        contentView.addSubview(titleLabel)
        contentView.addSubview(ratingStarsView)
        contentView.addSubview(ratingLabel)
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(reviewsHeaderLabel)
        contentView.addSubview(writeReviewButton)
        contentView.addSubview(reviewsStackView)
        
        slideshowCollectionView.delegate = self
        slideshowCollectionView.dataSource = self
        writeReviewButton.addTarget(self, action: #selector(writeReviewTapped), for: .touchUpInside)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            slideshowCollectionView.topAnchor.constraint(equalTo: contentView.topAnchor),
            slideshowCollectionView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            slideshowCollectionView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            slideshowCollectionView.heightAnchor.constraint(equalToConstant: 300),
            
            pageControl.bottomAnchor.constraint(equalTo: slideshowCollectionView.bottomAnchor, constant: -16),
            pageControl.centerXAnchor.constraint(equalTo: slideshowCollectionView.centerXAnchor),
            
            titleLabel.topAnchor.constraint(equalTo: slideshowCollectionView.bottomAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            ratingStarsView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            ratingStarsView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            ratingLabel.leadingAnchor.constraint(equalTo: ratingStarsView.trailingAnchor, constant: 8),
            ratingLabel.centerYAnchor.constraint(equalTo: ratingStarsView.centerYAnchor),
            
            descriptionLabel.topAnchor.constraint(equalTo: ratingStarsView.bottomAnchor, constant: 20),
            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            reviewsHeaderLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 32),
            reviewsHeaderLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            writeReviewButton.centerYAnchor.constraint(equalTo: reviewsHeaderLabel.centerYAnchor),
            writeReviewButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            reviewsStackView.topAnchor.constraint(equalTo: reviewsHeaderLabel.bottomAnchor, constant: 16),
            reviewsStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            reviewsStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            reviewsStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }
    
    private func configureWithGame() {
        titleLabel.text = game.title
        ratingStarsView.rating = game.rating
        ratingLabel.text = String(format: "%.1f", game.rating)
        descriptionLabel.text = game.description
        
        pageControl.numberOfPages = game.slideshow.count
        pageControl.currentPage = 0
    }
    
    // MARK: - Data
    
    private func fetchReviews() {
        FirebaseService.shared.fetchReviews(for: game.id) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let reviews):
                    self?.reviews = reviews
                    self?.updateReviewsUI()
                case .failure(let error):
                    print("Error fetching reviews: \(error)")
                }
            }
        }
    }
    
    private func updateReviewsUI() {
        reviewsHeaderLabel.text = "User Reviews (\(reviews.count))"
        
        reviewsStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        if reviews.isEmpty {
            let noReviewsLabel = UILabel()
            noReviewsLabel.text = "No reviews yet. Be the first to review!"
            noReviewsLabel.font = UIFont.systemFont(ofSize: 15)
            noReviewsLabel.textColor = ThemeManager.Colors.textSecondary
            noReviewsLabel.textAlignment = .center
            reviewsStackView.addArrangedSubview(noReviewsLabel)
        } else {
            for review in reviews {
                let reviewView = createReviewView(for: review)
                reviewsStackView.addArrangedSubview(reviewView)
            }
        }
    }
    
    private func createReviewView(for review: Review) -> UIView {
        let containerView = UIView()
        containerView.backgroundColor = ThemeManager.Colors.cardBackground
        containerView.layer.cornerRadius = 12
        containerView.layer.borderWidth = 1
        containerView.layer.borderColor = ThemeManager.Colors.border.cgColor
        
        let usernameLabel = UILabel()
        usernameLabel.text = review.username
        usernameLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        usernameLabel.textColor = ThemeManager.Colors.text
        usernameLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let dateLabel = UILabel()
        dateLabel.text = review.formattedDate
        dateLabel.font = UIFont.systemFont(ofSize: 13)
        dateLabel.textColor = ThemeManager.Colors.textSecondary
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let starsView = RatingStarsView(size: 14)
        starsView.rating = review.rating
        starsView.translatesAutoresizingMaskIntoConstraints = false
        
        let commentLabel = UILabel()
        commentLabel.text = review.comment
        commentLabel.font = UIFont.systemFont(ofSize: 15)
        commentLabel.textColor = ThemeManager.Colors.text
        commentLabel.numberOfLines = 0
        commentLabel.translatesAutoresizingMaskIntoConstraints = false
        
        containerView.addSubview(usernameLabel)
        containerView.addSubview(dateLabel)
        containerView.addSubview(starsView)
        containerView.addSubview(commentLabel)
        
        NSLayoutConstraint.activate([
            usernameLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 16),
            usernameLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            
            dateLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 16),
            dateLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            
            starsView.topAnchor.constraint(equalTo: usernameLabel.bottomAnchor, constant: 8),
            starsView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            
            commentLabel.topAnchor.constraint(equalTo: starsView.bottomAnchor, constant: 8),
            commentLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            commentLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            commentLabel.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -16)
        ])
        
        return containerView
    }
    
    // MARK: - Auto Scroll
    
    private func startAutoScroll() {
        autoScrollTimer = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: true) { [weak self] _ in
            self?.scrollToNextSlide()
        }
    }
    
    private func scrollToNextSlide() {
        currentSlideIndex = (currentSlideIndex + 1) % game.slideshow.count
        let indexPath = IndexPath(item: currentSlideIndex, section: 0)
        slideshowCollectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
        pageControl.currentPage = currentSlideIndex
    }
    
    // MARK: - Actions
    
    @objc private func writeReviewTapped() {
        guard let user = AuthService.shared.currentUser else { return }
        
        let reviewView = AddReviewView(frame: view.bounds)
        reviewView.configure(gameName: game.title)
        reviewView.delegate = self
        view.addSubview(reviewView)
    }
}

// MARK: - UICollectionViewDataSource

extension GameDetailsViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return game.slideshow.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SlideCell", for: indexPath) as! SlideCell
        cell.configure(with: game.slideshow[indexPath.item])
        return cell
    }
}

// MARK: - UICollectionViewDelegateFlowLayout

extension GameDetailsViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.bounds.width, height: 300)
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        let page = Int(scrollView.contentOffset.x / scrollView.bounds.width)
        currentSlideIndex = page
        pageControl.currentPage = page
    }
}

// MARK: - UICollectionViewDelegate

extension GameDetailsViewController: UICollectionViewDelegate {}

// MARK: - AddReviewViewDelegate

extension GameDetailsViewController: AddReviewViewDelegate {
    func addReviewView(_ view: AddReviewView, didSubmitRating rating: Double, comment: String) {
        guard let user = AuthService.shared.currentUser else { return }
        
        FirebaseService.shared.addReview(gameId: game.id, gameName: game.title, userId: user.uid, username: user.username, rating: rating, comment: comment) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success:
                    let alert = UIAlertController(title: "Success", message: "Your review has been submitted!", preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "OK", style: .default))
                    self?.present(alert, animated: true)
                case .failure(let error):
                    let alert = UIAlertController(title: "Error", message: error.localizedDescription, preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "OK", style: .default))
                    self?.present(alert, animated: true)
                }
            }
        }
    }
}

// MARK: - SlideCell

class SlideCell: UICollectionViewCell {
    private let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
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
        contentView.addSubview(imageView)
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }
    
    func configure(with urlString: String) {
        guard let url = URL(string: urlString) else { return }
        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let data = data, let image = UIImage(data: data) else { return }
            DispatchQueue.main.async {
                self?.imageView.image = image
            }
        }.resume()
    }
}
