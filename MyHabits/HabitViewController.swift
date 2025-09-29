//
//  HabitViewController.swift
//  MyHabits
//
//  Created by MAXIM GORNOSTAEV on 27.08.2025.
//

import UIKit

class HabitViewController: UIViewController {

    var habit: Habit?


    private let nameLabel: UILabel = {
        let label = UILabel()
        label.text = "НАЗВАНИЕ"
        label.font = .systemFont(ofSize: 13, weight: .semibold)
        label.textColor = .black
        return label
    }()

    private let nameField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Бегать по утрам, спать 8 часов и т.п."
        tf.font = .systemFont(ofSize: 17)
        tf.textColor = .systemBlue
        return tf
    }()

    private let colorLabel: UILabel = {
        let label = UILabel()
        label.text = "ЦВЕТ"
        label.font = .systemFont(ofSize: 13, weight: .semibold)
        label.textColor = .black
        return label
    }()

    private let colorButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.backgroundColor = .systemOrange
        btn.layer.cornerRadius = 20
        btn.translatesAutoresizingMaskIntoConstraints = false

        // фиксируем размер
        NSLayoutConstraint.activate([
            btn.widthAnchor.constraint(equalToConstant: 40),
            btn.heightAnchor.constraint(equalToConstant: 40)
        ])

        return btn
    }()


    private let timeLabel: UILabel = {
        let label = UILabel()
        label.text = "ВРЕМЯ"
        label.font = .systemFont(ofSize: 13, weight: .semibold)
        label.textColor = .black
        return label
    }()

    private let timeValueLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 17)
        label.textColor = .label
        return label
    }()

    private let datePicker: UIDatePicker = {
        let dp = UIDatePicker()
        dp.datePickerMode = .time
        dp.preferredDatePickerStyle = .wheels
        dp.locale = Locale(identifier: "en_US_POSIX") // AM/PM
        dp.calendar = Calendar(identifier: .gregorian)
        return dp
    }()

    private let deleteButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Удалить привычку", for: .normal)
        btn.setTitleColor(.systemRed, for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        return btn
    }()



    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        // Навбар
        title = habit == nil ? "Создать" : "Править привычку"
        navigationController?.navigationBar.prefersLargeTitles = false
        navigationController?.navigationBar.titleTextAttributes = [.foregroundColor: UIColor.label]

        navigationItem.leftBarButtonItem = UIBarButtonItem(
            title: "Отменить",
            style: .plain,
            target: self,
            action: #selector(cancelTapped)
        )
        navigationItem.leftBarButtonItem?.tintColor = .systemPurple

        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Сохранить",
            style: .done,
            target: self,
            action: #selector(saveTapped)
        )
        navigationItem.rightBarButtonItem?.tintColor = .systemPurple
        colorButton.addTarget(self, action: #selector(colorTapped), for: .touchUpInside)
            datePicker.addTarget(self, action: #selector(timeChanged), for: .valueChanged)

        
        
        
        setupLayout()

        if let habit = habit {
            fillFields(with: habit)
            setupDeleteButton()
        } else {
            updateTimeLabel(with: Date())
        }
    }

    
    private func setupLayout() {
      
        let colorStack = UIStackView(arrangedSubviews: [colorLabel, colorButton])
        colorStack.axis = .horizontal
        colorStack.spacing = 12
        colorStack.alignment = .center
        colorButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            colorButton.widthAnchor.constraint(equalToConstant: 40),
            colorButton.heightAnchor.constraint(equalToConstant: 40)
        ])
        colorButton.layer.cornerRadius = 20

     
        let stack = UIStackView(arrangedSubviews: [
            nameLabel, nameField,
            colorStack,
            timeLabel, timeValueLabel,
            datePicker
        ])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
    }

    private func setupDeleteButton() {
        view.addSubview(deleteButton)
        deleteButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            deleteButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            deleteButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
        ])

        deleteButton.addTarget(self, action: #selector(deleteTapped), for: .touchUpInside)
    }
    @objc private func deleteTapped() {
        guard let habit = habit else { return }

        let alert = UIAlertController(
            title: "Удалить привычку",
            message: "Вы хотите удалить привычку \"\(habit.name)\"?",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "Отмена", style: .cancel, handler: nil))
        alert.addAction(UIAlertAction(title: "Удалить", style: .destructive, handler: { _ in
            let store = HabitsStore.shared
            if let index = store.habits.firstIndex(of: habit) {
                store.habits.remove(at: index)
            }
            self.dismiss(animated: true)
        }))

        present(alert, animated: true)
    }

    @objc private func cancelTapped() {
        dismiss(animated: true)
    }

    @objc private func saveTapped() {
        let store = HabitsStore.shared
        let name = nameField.text ?? ""
        let color = colorButton.backgroundColor ?? .systemOrange
        let date = datePicker.date

        // Проверка на пустое название
        guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
            let alert = UIAlertController(title: "Ошибка",
                                          message: "Введите название привычки",
                                          preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }

        if let editingHabit = habit {
            // Редактирование существующей привычки
            editingHabit.name = name
            editingHabit.color = color
            editingHabit.date = date
            store.save()
        } else {
            // Создание новой привычки
            let newHabit = Habit(name: name, date: date, color: color)
            store.habits.append(newHabit)
            store.save()
            
            // Сообщаем другим экранам об изменениях
            NotificationCenter.default.post(
                name: NSNotification.Name("habitAddedOrUpdated"),
                object: nil
            )
        }

        dismiss(animated: true)
    }


    @objc private func colorTapped() {
        let picker = UIColorPickerViewController()
        picker.selectedColor = colorButton.backgroundColor ?? .systemOrange
        picker.delegate = self
        present(picker, animated: true)
    }

    @objc private func timeChanged() {
        updateTimeLabel(with: datePicker.date)
    }

    private func updateTimeLabel(with date: Date) {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "h:mm a" 
        let timeString = formatter.string(from: date)

        let fullText = NSMutableAttributedString(
            string: "Каждый день в ",
            attributes: [.foregroundColor: UIColor.label]
        )
        fullText.append(NSAttributedString(
            string: timeString,
            attributes: [.foregroundColor: UIColor.systemPurple]
        ))

        timeValueLabel.attributedText = fullText
    }

    private func fillFields(with habit: Habit) {
        nameField.text = habit.name
        colorButton.backgroundColor = habit.color
        datePicker.date = habit.date
        updateTimeLabel(with: habit.date)
    }
}


extension HabitViewController: UIColorPickerViewControllerDelegate {
    func colorPickerViewControllerDidSelectColor(_ viewController: UIColorPickerViewController) {
        colorButton.backgroundColor = viewController.selectedColor
        
        
        
        
    }
}
