//
//  HabitCollectionViewCell.swift
//  MyHabits
//
//  Created by MAXIM GORNOSTAEV on 27.08.2025.
//

import UIKit

class HabitCollectionViewCell: UICollectionViewCell {
    static let identifier = "HabitCollectionViewCell"

    var didTapCircle: (() -> Void)?

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 2
        label.font = .systemFont(ofSize: 17, weight: .semibold)
        return label
    }()

    private let timeLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13)
        label.textColor = .secondaryLabel
        return label
    }()

    private let counterLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13)
        label.textColor = .secondaryLabel
        return label
    }()

    private let colorCircle: UIButton = {
        let btn = UIButton(type: .system)
        btn.layer.cornerRadius = 18
        btn.tintColor = .white
        btn.layer.masksToBounds = true
        btn.setImage(nil, for: .normal)
        return btn
    }()

    private let timeFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "HH:mm"
        return f
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.backgroundColor = .systemBackground
        contentView.layer.cornerRadius = 8
        contentView.layer.masksToBounds = true
        setupLayout()
        colorCircle.addTarget(self, action: #selector(circleTapped), for: .touchUpInside)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupLayout() {
        [nameLabel, timeLabel, counterLabel, colorCircle].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }

        NSLayoutConstraint.activate([
            // Название и время
            nameLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            nameLabel.trailingAnchor.constraint(lessThanOrEqualTo: colorCircle.leadingAnchor, constant: -12),

            timeLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            timeLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            timeLabel.trailingAnchor.constraint(equalTo: nameLabel.trailingAnchor),

            // Счётчик
            counterLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            counterLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),

            // Круг справа по центру
            colorCircle.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            colorCircle.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            colorCircle.widthAnchor.constraint(equalToConstant: 36),
            colorCircle.heightAnchor.constraint(equalToConstant: 36)
        ])
    }

    func configure(habit: Habit) {
        nameLabel.text = habit.name
        nameLabel.textColor = habit.color
        timeLabel.text = "Каждый день в \(timeFormatter.string(from: habit.date))"
        counterLabel.text = "Счётчик: \(habit.trackDates.count)"

        let store = HabitsStore.shared
        let isTracked = store.habit(habit, isTrackedIn: Date())

        if isTracked {
            colorCircle.backgroundColor = habit.color
            colorCircle.setImage(UIImage(systemName: "checkmark"), for: .normal)
        } else {
            colorCircle.backgroundColor = habit.color
            colorCircle.setImage(nil, for: .normal)
        }
    }

    @objc private func circleTapped() {
        didTapCircle?()
    }
}
