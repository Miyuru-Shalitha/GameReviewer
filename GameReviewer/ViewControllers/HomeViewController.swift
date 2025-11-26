//
//  HomeViewController.swift
//  GameReviewer
//

import UIKit

class HomeViewController: UIViewController {
    
    private var games: [Game] = []
    private var filteredGames: [Game] = []
    private var isLoading = true
    
    private let searchBar: SearchBarView = {
        let searchBar = SearchBarView()
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        return searchBar
    }()
    
    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumInteritemSpacing = 16
        layout.minimumLineSpacing = 20
        layout.sectionInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .clear
        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.register(GameCell.self, forCellWithReuseIdentifier: "GameCell")
        return cv
    }()
    
    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.color = ThemeManager.Colors.primary
        indicator.hidesWhenStopped = true
        indicator.translatesAutoresizingMaskIntoConstraints = false
        return indicator
    }()
    
    private let loadingLabel: UILabel = {
        let label = UILabel()
        label.text = "Loading games..."
        label.font = UIFont.systemFont(ofSize: 17)
        label.textColor = ThemeManager.Colors.textSecondary
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupNavigationBar()
        fetchGames()
    }
    
    // MARK: - Setup
    
    private func setupView() {
        view.backgroundColor = ThemeManager.Colors.background
        
        view.addSubview(searchBar)
        view.addSubview(collectionView)
        view.addSubview(activityIndicator)
        view.addSubview(loadingLabel)
        
        collectionView.delegate = self
        collectionView.dataSource = self
        searchBar.delegate = self
        
        NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            searchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            searchBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            searchBar.heightAnchor.constraint(equalToConstant: 60),
            
            collectionView.topAnchor.constraint(equalTo: searchBar.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            loadingLabel.topAnchor.constraint(equalTo: activityIndicator.bottomAnchor, constant: 12),
            loadingLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
        
        activityIndicator.startAnimating()
    }
    
    private func setupNavigationBar() {
        title = "Games"
        
        let profileButton = UIBarButtonItem(image: UIImage(systemName: "person.circle"), style: .plain, target: self, action: #selector(profileTapped))
        
        if let user = AuthService.shared.currentUser, user.isAdmin {
            let adminButton = UIBarButtonItem(image: UIImage(systemName: "gearshape"), style: .plain, target: self, action: #selector(adminTapped))
            navigationItem.rightBarButtonItems = [profileButton, adminButton]
        } else {
            navigationItem.rightBarButtonItem = profileButton
        }
    }
    
    // MARK: - Data
    
    private func fetchGames() {
        FirebaseService.shared.fetchGames { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                self?.activityIndicator.stopAnimating()
                self?.loadingLabel.isHidden = true
                
                switch result {
                case .success(let games):
                    self?.games = games
                    self?.filteredGames = games
                    self?.collectionView.reloadData()
                case .failure(let error):
                    print("Error fetching games: \(error)")
                }
            }
        }
    }
    
    // MARK: - Actions
    
    @objc private func profileTapped() {
        let profileVC = ProfileViewController()
        navigationController?.pushViewController(profileVC, animated: true)
    }
    
    @objc private func adminTapped() {
        let adminVC = AdminViewController()
        navigationController?.pushViewController(adminVC, animated: true)
    }
}

// MARK: - UICollectionViewDataSource

extension HomeViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return filteredGames.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "GameCell", for: indexPath) as! GameCell
        cell.configure(with: filteredGames[indexPath.item])
        return cell
    }
}

// MARK: - UICollectionViewDelegate

extension HomeViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let game = filteredGames[indexPath.item]
        let detailsVC = GameDetailsViewController(game: game)
        navigationController?.pushViewController(detailsVC, animated: true)
    }
}

// MARK: - UICollectionViewDelegateFlowLayout

extension HomeViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let spacing: CGFloat = 16
        let columns: CGFloat = 2
        let totalSpacing = spacing * (columns + 1)
        let width = (collectionView.bounds.width - totalSpacing) / columns
        return CGSize(width: width, height: width * 1.5)
    }
}

// MARK: - SearchBarViewDelegate

extension HomeViewController: SearchBarViewDelegate {
    func searchBarView(_ searchBar: SearchBarView, didChangeText text: String) {
        if text.isEmpty {
            filteredGames = games
        } else {
            filteredGames = games.filter { $0.title.lowercased().contains(text.lowercased()) }
        }
        collectionView.reloadData()
    }
}

// MARK: - GameCell

class GameCell: UICollectionViewCell {
    private let gameCardView = GameCardView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    private func setupView() {
        gameCardView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(gameCardView)
        
        NSLayoutConstraint.activate([
            gameCardView.topAnchor.constraint(equalTo: contentView.topAnchor),
            gameCardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            gameCardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            gameCardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }
    
    func configure(with game: Game) {
        gameCardView.configure(with: game)
    }
}
