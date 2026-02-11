import UIKit

final class BlockAppsCardView: UIView {

    override init(frame: CGRect) {
        super.init(frame: frame)

        backgroundColor = AppColors.cardBackground
        layer.cornerRadius = 18

        // Title
        let titleLabel = UILabel()
        titleLabel.text = "Block Apps"
        titleLabel.font = .systemFont(ofSize: 16, weight: .semibold)

        let subtitleLabel = UILabel()
        subtitleLabel.text = "9 blocked"
        subtitleLabel.font = .systemFont(ofSize: 14)
        subtitleLabel.textColor = .secondaryLabel

        let textStack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        textStack.axis = .vertical
        textStack.spacing = 4

        // App icons stack (OVERLAPPING)
        let iconsStack = UIStackView()
        iconsStack.axis = .horizontal
        iconsStack.spacing = -12   // 👈 overlap
        iconsStack.alignment = .center

        let colors: [UIColor] = [
            .systemRed,
            .systemGreen,
            .systemBlue,
            .systemTeal,
            .systemGray
        ]

        for i in 0..<5 {
            let circle = makeCircle(
                text: i == 4 ? "130+" : nil,
                color: i == 4 ? .white : colors[i]
            )
            iconsStack.addArrangedSubview(circle)
        }

        addSubview(textStack)
        addSubview(iconsStack)

        textStack.translatesAutoresizingMaskIntoConstraints = false
        iconsStack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            textStack.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            textStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),

            iconsStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            iconsStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16)
        ])
    }

    private func makeCircle(text: String?, color: UIColor) -> UIView {
        let view = UIView()
        view.backgroundColor = color
        view.layer.cornerRadius = 22
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.systemGray4.cgColor

        view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            view.widthAnchor.constraint(equalToConstant: 44),
            view.heightAnchor.constraint(equalToConstant: 44)
        ])

        if let text {
            let label = UILabel()
            label.text = text
            label.font = .systemFont(ofSize: 14, weight: .semibold)
            label.textAlignment = .center
            label.textColor = .label

            view.addSubview(label)
            label.translatesAutoresizingMaskIntoConstraints = false

            NSLayoutConstraint.activate([
                label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
            ])
        }

        return view
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

