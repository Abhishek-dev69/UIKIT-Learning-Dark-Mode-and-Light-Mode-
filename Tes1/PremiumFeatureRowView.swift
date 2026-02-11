import UIKit

enum PremiumFeatureState {
    case locked
    case active
}

final class PremiumFeatureRowView: UIView {

    private var currentState: PremiumFeatureState = .locked

    private let iconBg = UIView()
    private let iconView = UIImageView()
    private let rightLabel = UILabel()
    private let lockIcon = UIImageView(image: UIImage(systemName: "lock.fill"))

    var onTap: (() -> Void)?

    init(
        icon: UIImage?,
        title: String,
        subtitle: String,
        state: PremiumFeatureState
    ) {
        super.init(frame: .zero)
        currentState = state

        backgroundColor = .systemBackground
        layer.cornerRadius = 16
        layer.borderWidth = 1

        // Enable tap
        isUserInteractionEnabled = true
        let tap = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        addGestureRecognizer(tap)

        // Icon
        iconBg.layer.cornerRadius = 12
        iconView.image = icon
        iconView.contentMode = .scaleAspectFit

        iconBg.addSubview(iconView)
        iconView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            iconView.centerXAnchor.constraint(equalTo: iconBg.centerXAnchor),
            iconView.centerYAnchor.constraint(equalTo: iconBg.centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 20),
            iconView.heightAnchor.constraint(equalToConstant: 20)
        ])

        // Text
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 16, weight: .semibold)

        let subtitleLabel = UILabel()
        subtitleLabel.text = subtitle
        subtitleLabel.font = .systemFont(ofSize: 13)
        subtitleLabel.textColor = .secondaryLabel

        let textStack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        textStack.axis = .vertical
        textStack.spacing = 4

        // Right indicator
        rightLabel.font = .systemFont(ofSize: 12, weight: .bold)
        lockIcon.tintColor = .tertiaryLabel

        let stack = UIStackView(arrangedSubviews: [
            iconBg,
            textStack,
            UIView(),
            rightLabel,
            lockIcon
        ])
        stack.alignment = .center
        stack.spacing = 14

        addSubview(stack)

        [iconBg, stack].forEach { $0.translatesAutoresizingMaskIntoConstraints = false }

        NSLayoutConstraint.activate([
            iconBg.widthAnchor.constraint(equalToConstant: 44),
            iconBg.heightAnchor.constraint(equalToConstant: 44),

            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            stack.topAnchor.constraint(equalTo: topAnchor, constant: 14),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -14)
        ])

        setState(state)
    }

    @objc private func handleTap() {
        onTap?()
    }

    func setState(_ state: PremiumFeatureState) {
        currentState = state
        layer.removeAllAnimations()

        switch state {
        case .active:
            backgroundColor = AppColors.screenBackground
            layer.borderColor = UIColor.systemGreen.cgColor
            layer.shadowColor = UIColor.systemGreen.cgColor
            layer.shadowOpacity = 0.3
            layer.shadowRadius = 10
            layer.shadowOffset = .zero

            iconBg.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.2)
            iconView.tintColor = .systemGreen
            rightLabel.text = "ACTIVE"
            rightLabel.textColor = .systemGreen
            lockIcon.isHidden = true
            animateGlow()

        case .locked:
            backgroundColor = AppColors.cardBackground
            layer.borderColor = AppColors.border.cgColor
            layer.shadowOpacity = 0

            iconBg.backgroundColor = UIColor.systemGray5
            iconView.tintColor = .secondaryLabel
            rightLabel.text = ""
            lockIcon.isHidden = false
        }
    }

    private func animateGlow() {
        let animation = CABasicAnimation(keyPath: "shadowOpacity")
        animation.fromValue = 0.15
        animation.toValue = 0.35
        animation.duration = 1.2
        animation.autoreverses = true
        animation.repeatCount = .infinity
        layer.add(animation, forKey: "glow")
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}


