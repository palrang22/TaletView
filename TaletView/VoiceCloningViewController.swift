//
//  VoiceCloningViewController.swift
//  TaletView
//
//  Created by 김승희 on 10/27/25.
//

import UIKit

import SnapKit
import Then


final class VoiceCloningViewController: UIViewController {
    
    // MARK: - UI Components
    private let scrollView = UIScrollView().then {
        $0.showsVerticalScrollIndicator = false
    }
    private let contentView = UIView()
    
    private let makeVoicesView = UIImageView().then {
        $0.image = UIImage.makeVoices
        $0.contentMode = .scaleAspectFit
    }
    
    private let myVoiceTitleLabel = UILabel().then {
        $0.text = "My Voice"
        $0.font = .boldSystemFont(ofSize: 18)
        $0.textColor = .black
    }
    
    private let editButton = UIButton(type: .system).then {
        $0.setTitle("편집", for: .normal)
        $0.titleLabel?.font = .systemFont(ofSize: 14)
        $0.setTitleColor(.systemOrange, for: .normal)
    }
    
    private let deleteButton = UIButton(type: .system).then {
        $0.setTitle("삭제", for: .normal)
        $0.titleLabel?.font = .systemFont(ofSize: 14)
        $0.setTitleColor(.systemOrange, for: .normal)
        $0.isHidden = true
    }
    
    private let cancelButton = UIButton(type: .system).then {
        $0.setTitle("취소", for: .normal)
        $0.titleLabel?.font = .systemFont(ofSize: 14)
        $0.setTitleColor(.darkGray, for: .normal)
        $0.isHidden = true
    }
    
    private lazy var collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout()).then {
        $0.register(VoiceCloningCell.self, forCellWithReuseIdentifier: VoiceCloningCell.identifier)
        $0.backgroundColor = .clear
        $0.dataSource = self
        $0.delegate = self
        $0.showsVerticalScrollIndicator = false
    }
    
    // MARK: - Data
    private var voiceList: [String] = ["아빠 목소리!!", "아빠 목소리!!", "아빠 목소리!!", "아빠 목소리!!"]
    private var isEditingMode = false
    
    // MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupLayout()
        setupActions()
        bind()
    }
    
    // MARK: - func
    private func toggleEditMode(_ enable: Bool) {
        isEditingMode = enable
        editButton.isHidden = enable
        deleteButton.isHidden = !enable
        cancelButton.isHidden = !enable
        collectionView.reloadData()
    }
    
    private func deleteSelectedVoices() {
        print("선택된 목소리 삭제")
        toggleEditMode(false)
    }
    
    private func layout() -> UICollectionViewFlowLayout {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.itemSize = CGSize(width: UIScreen.main.bounds.width - 32, height: 120)
        layout.minimumLineSpacing = 12
        return layout
    }
    
    // MARK: - Bind
    private func bind() {
        
    }
    
    // MARK: - Setup Layout
    private func setupLayout() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        [makeVoicesView, myVoiceTitleLabel, editButton, deleteButton, cancelButton, collectionView].forEach {
            contentView.addSubview($0)
        }
        
        scrollView.snp.makeConstraints {
            $0.edges.equalTo(view.safeAreaLayoutGuide)
        }
        
        contentView.snp.makeConstraints {
            $0.edges.equalToSuperview()
            $0.width.equalToSuperview()
        }
        
        makeVoicesView.snp.makeConstraints {
            $0.top.equalTo(contentView.safeAreaLayoutGuide).offset(20)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(200)
        }
        
        myVoiceTitleLabel.snp.makeConstraints {
            $0.top.equalTo(makeVoicesView.snp.bottom).offset(24)
            $0.leading.equalTo(makeVoicesView)
        }
        
        editButton.snp.makeConstraints {
            $0.centerY.equalTo(myVoiceTitleLabel)
            $0.trailing.equalTo(makeVoicesView)
        }
        
        deleteButton.snp.makeConstraints {
            $0.centerY.equalTo(myVoiceTitleLabel)
            $0.trailing.equalTo(cancelButton.snp.leading).offset(-8)
        }
        
        cancelButton.snp.makeConstraints {
            $0.centerY.equalTo(myVoiceTitleLabel)
            $0.trailing.equalTo(makeVoicesView)
        }
        
        collectionView.snp.makeConstraints {
            $0.top.equalTo(myVoiceTitleLabel.snp.bottom).offset(16)
            $0.leading.trailing.equalTo(makeVoicesView)
            $0.bottom.equalTo(contentView.safeAreaLayoutGuide).inset(20)
            $0.height.equalTo(voiceList.count * 120 + 36)
        }
    }
    
    private func setupActions() {
        editButton.addAction(UIAction { [weak self] _ in
            self?.toggleEditMode(true)
        }, for: .touchUpInside)
        
        cancelButton.addAction(UIAction { [weak self] _ in
            self?.toggleEditMode(false)
        }, for: .touchUpInside)
        
        deleteButton.addAction(UIAction { [weak self] _ in
            self?.deleteSelectedVoices()
        }, for: .touchUpInside)
    }
}

// MARK: - UICollectionViewDataSource & Delegate
extension VoiceCloningViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        voiceList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: VoiceCloningCell.identifier,
            for: indexPath
        ) as? VoiceCloningCell else { return UICollectionViewCell() }
        
        let title = voiceList[indexPath.item]
        cell.configure(title: title, isEditing: isEditingMode)
        return cell
    }
}

// MARK: - Cell
final class VoiceCloningCell: UICollectionViewCell {
    
    static let identifier = "VoiceCloningCell"
    
    private let avatarView = UIImageView().then {
        $0.image = UIImage.sampleCharacter
        $0.layer.cornerRadius = 8
        $0.clipsToBounds = true
        $0.contentMode = .scaleAspectFit
    }
    
    private let titleLabel = UILabel().then {
        $0.font = .systemFont(ofSize: 15, weight: .medium)
        $0.textColor = .black
    }
    
    private let playButton = UIButton(type: .system).then {
        $0.setImage(UIImage(systemName: "play.circle.fill"), for: .normal)
        $0.tintColor = .systemOrange
    }
    
    private let checkBox = UIButton(type: .system).then {
        $0.setImage(UIImage(systemName: "square"), for: .normal)
        $0.tintColor = .systemOrange
        $0.isHidden = true
    }
    
    private var isChecked = false
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupLayout()
        setupShadow()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    private func setupLayout() {
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 10
        
        [avatarView, titleLabel, playButton, checkBox].forEach { contentView.addSubview($0) }
        
        avatarView.snp.makeConstraints {
            $0.leading.equalToSuperview()
            $0.centerY.equalToSuperview()
            $0.height.equalTo(96)
            $0.width.equalTo(112)
        }
        
        titleLabel.snp.makeConstraints {
            $0.leading.equalTo(avatarView.snp.trailing).offset(12)
            $0.centerY.equalToSuperview()
        }
        
        playButton.snp.makeConstraints {
            $0.trailing.equalToSuperview().inset(12)
            $0.centerY.equalToSuperview()
            $0.size.equalTo(35)
        }
        
        checkBox.snp.makeConstraints {
            $0.trailing.equalToSuperview().inset(12)
            $0.centerY.equalToSuperview()
            $0.size.equalTo(26)
        }
        
        checkBox.addAction(UIAction { [weak self] _ in
            self?.toggleCheck()
        }, for: .touchUpInside)
    }
    
    private func setupShadow() {
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.08
        layer.shadowOffset = CGSize(width: 0, height: 3)
        layer.shadowRadius = 5
    }
    
    func configure(title: String, isEditing: Bool) {
        titleLabel.text = title
        playButton.isHidden = isEditing
        checkBox.isHidden = !isEditing
    }
    
    private func toggleCheck() {
        isChecked.toggle()
        let imageName = isChecked ? "checkmark.square.fill" : "square"
        checkBox.setImage(UIImage(systemName: imageName), for: .normal)
    }
}
