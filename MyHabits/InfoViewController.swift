//
//  InfoViewController.swift
//  MyHabits
//
//  Created by MAXIM GORNOSTAEV on 27.08.2025.
//

import UIKit

class InfoViewController: UIViewController {
    
    private let scrollView = UIScrollView()
    private let contentLabel: UILabel = {
        let label = UILabel()
        label.text = """
Прохождение этапов, за которые за 21 день вырабатывается привычка, подчиняется следующему алгоритму:
        
1. Провести 1 день без обращения
к старым привычкам, стараться вести себя так, как будто цель, загаданная
в перспективу, находится на расстоянии шага.

2. Выдержать 2 дня в прежнем состоянии самоконтроля.

3. Отметить в дневнике первую неделю изменений и подвести первые итоги — что оказалось тяжело, что — легче,
с чем еще предстоит серьезно бороться.

4. Поздравить себя с прохождением первого серьезного порога в 21 день.
За это время отказ от дурных наклонностей уже примет форму осознанного преодоления и человек сможет больше работать в сторону принятия
положительных качеств.

5. Держать планку 40 дней. Практикующий методику уже чувствует себя освободившимся от прошлого негатива и двигается в нужном направлении с
хорошей динамикой.

6. На 90-й день соблюдения техники все лишнее из «прошлой жизни» перестает напоминать о себе, и человек, оглянувшись назад, осознает себя
полностью обновившимся.
"""
        
        
        
        label.numberOfLines = 0
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Инфо"
        view.backgroundColor = .systemBackground


        view.addSubview(scrollView)
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentLabel)
        contentLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            contentLabel.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 16),
            contentLabel.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -16),
            contentLabel.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 16),
            contentLabel.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -16),
            contentLabel.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -32)
       


        
        
        
        ])
    }
}
