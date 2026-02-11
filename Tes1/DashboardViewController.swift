
import UIKit

final class DashboardViewController: UIViewController {

    private let scrollView = UIScrollView()
    private let contentView = UIView()

    private let upgradeButton = UIButton(type: .system)

    private let welcomeLabel = UILabel()
    private let nameLabel = UILabel()
    private let profileImageView = UIImageView()

    private let usageCard = InfoCardView(title: "Daily usage", value: "20 hrs 10 min")
    private let focusCard = InfoCardView(title: "Focus Time", value: "1 hr 05 min")
    private let blockAppsCard = BlockAppsCardView()

    private let setLockRow = SettingsRowView(
        icon: UIImage(systemName: "lock"),
        title: "Set Lock",
        subtitle: "Disabled"
    )

    private let premiumLabel = UILabel()

    private let lofiRow = PremiumFeatureRowView(
        icon: UIImage(systemName: "music.note"),
        title: "Lofi Mode",
        subtitle: "App blocks and plays lofi music",
        state: .locked
    )

    private let focusCycleRow = PremiumFeatureRowView(
        icon: UIImage(systemName: "timer"),
        title: "Focus Cycle",
        subtitle: "5 min use, 5 min block",
        state: .locked
    )

    private let fitnessRow = PremiumFeatureRowView(
        icon: UIImage(systemName: "dumbbell"),
        title: "Fitness Unlock",
        subtitle: "10 pushups = 10 mins",
        state: .active   // ⭐ glowing
    )

    private let socialRow = PremiumFeatureRowView(
        icon: UIImage(systemName: "person.2"),
        title: "Social Paywall",
        subtitle: "Pay friend ₹10",
        state: .locked
    )
    private lazy var premiumRows: [PremiumFeatureRowView] = [
        lofiRow,
        focusCycleRow,
        fitnessRow,
        socialRow
    ]


    private let helpImage = UIImageView()
    private let contactButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = AppColors.screenBackground
        contentView.backgroundColor = .clear
        setupUI()
        setupPremiumInteractions()
        setupConstraints()
    }
}
private extension DashboardViewController {

    func setupPremiumInteractions() {

        for row in premiumRows {
            row.onTap = { [weak self, weak row] in
                guard let self, let selectedRow = row else { return }

                // Deactivate all
                self.premiumRows.forEach {
                    $0.setState(.locked)
                }

                // Activate selected
                selectedRow.setState(.active)
            }
        }
    }
}


private extension DashboardViewController {

    func setupUI() {

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        upgradeButton.setTitle("💎  Upgrade your plan", for: .normal)
        upgradeButton.setTitleColor(.systemBlue, for: .normal)
        upgradeButton.titleLabel?.font = .systemFont(ofSize: 15, weight: .medium)
        upgradeButton.layer.cornerRadius = 22
        upgradeButton.layer.borderWidth = 1
        upgradeButton.layer.borderColor = UIColor.systemPurple.cgColor

        welcomeLabel.text = "Welcome back,"
        welcomeLabel.textColor = .secondaryLabel
        welcomeLabel.font = .systemFont(ofSize: 15)

        nameLabel.text = "Abhishek Singh"
        nameLabel.font = .systemFont(ofSize: 20, weight: .semibold)

        profileImageView.image = UIImage(systemName: "person.circle.fill")
        profileImageView.tintColor = .secondaryLabel

        premiumLabel.text = "Premium Features"
        premiumLabel.font = .systemFont(ofSize: 16, weight: .semibold)

        helpImage.image = UIImage(systemName: "person.crop.circle.badge.questionmark")
        helpImage.tintColor = .label

        contactButton.setTitle("Contact us", for: .normal)
        contactButton.backgroundColor = UIColor(red: 0.98, green: 0.82, blue: 0.30, alpha: 1)
        contactButton.setTitleColor(.black, for: .normal)
        contactButton.layer.cornerRadius = 24

        // ✅ ADD *ALL* VIEWS TO contentView
        [
            upgradeButton,
            welcomeLabel, nameLabel, profileImageView,
            usageCard, focusCard, blockAppsCard,
            setLockRow,
            premiumLabel,
            lofiRow, focusCycleRow, fitnessRow, socialRow,
            helpImage, contactButton
        ].forEach { contentView.addSubview($0) }
    }
}


private extension DashboardViewController {

    func setupConstraints() {

        [scrollView, contentView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])

        upgradeButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            upgradeButton.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            upgradeButton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            upgradeButton.heightAnchor.constraint(equalToConstant: 44),
            upgradeButton.widthAnchor.constraint(equalToConstant: 220)
        ])

        welcomeLabel.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        profileImageView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            welcomeLabel.topAnchor.constraint(equalTo: upgradeButton.bottomAnchor, constant: 20),
            welcomeLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),

            nameLabel.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: 4),
            nameLabel.leadingAnchor.constraint(equalTo: welcomeLabel.leadingAnchor),

            profileImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            profileImageView.centerYAnchor.constraint(equalTo: nameLabel.centerYAnchor),
            profileImageView.heightAnchor.constraint(equalToConstant: 40),
            profileImageView.widthAnchor.constraint(equalToConstant: 40)
        ])

        layoutCards()
        layoutBottomSection()
    }

    // ✅ NOW INSIDE THE CLASS → NO ERRORS
    func layoutCards() {

        [usageCard, focusCard, blockAppsCard].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }

        NSLayoutConstraint.activate([
            usageCard.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 20),
            usageCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            usageCard.widthAnchor.constraint(equalToConstant: 160),
            usageCard.heightAnchor.constraint(equalToConstant: 90),

            focusCard.topAnchor.constraint(equalTo: usageCard.bottomAnchor, constant: 12),
            focusCard.leadingAnchor.constraint(equalTo: usageCard.leadingAnchor),
            focusCard.widthAnchor.constraint(equalTo: usageCard.widthAnchor),
            focusCard.heightAnchor.constraint(equalTo: usageCard.heightAnchor),

            blockAppsCard.topAnchor.constraint(equalTo: usageCard.topAnchor),
            blockAppsCard.leadingAnchor.constraint(equalTo: usageCard.trailingAnchor, constant: 12),
            blockAppsCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),

            blockAppsCard.heightAnchor.constraint(
                equalTo: usageCard.heightAnchor,
                multiplier: 2,
                constant: 12
            )
        ])
    }

    // ✅ THIS FUNCTION WAS MISSING
    func layoutBottomSection() {

        let needHelpLabel = UILabel()
        needHelpLabel.text = "Need help?"
        needHelpLabel.font = .systemFont(ofSize: 14, weight: .medium)
        needHelpLabel.textColor = .secondaryLabel
        contentView.addSubview(needHelpLabel)

        [
            setLockRow,
            premiumLabel,
            lofiRow,
            focusCycleRow,
            fitnessRow,
            socialRow,
            helpImage,
            needHelpLabel,
            contactButton
        ].forEach { $0.translatesAutoresizingMaskIntoConstraints = false }

        NSLayoutConstraint.activate([

            setLockRow.topAnchor.constraint(equalTo: blockAppsCard.bottomAnchor, constant: 16),
            setLockRow.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            setLockRow.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            setLockRow.heightAnchor.constraint(equalToConstant: 60),

            premiumLabel.topAnchor.constraint(equalTo: setLockRow.bottomAnchor, constant: 20),
            premiumLabel.leadingAnchor.constraint(equalTo: setLockRow.leadingAnchor),

            lofiRow.topAnchor.constraint(equalTo: premiumLabel.bottomAnchor, constant: 12),
            lofiRow.leadingAnchor.constraint(equalTo: setLockRow.leadingAnchor),
            lofiRow.trailingAnchor.constraint(equalTo: setLockRow.trailingAnchor),

            focusCycleRow.topAnchor.constraint(equalTo: lofiRow.bottomAnchor, constant: 10),
            focusCycleRow.leadingAnchor.constraint(equalTo: lofiRow.leadingAnchor),
            focusCycleRow.trailingAnchor.constraint(equalTo: lofiRow.trailingAnchor),

            fitnessRow.topAnchor.constraint(equalTo: focusCycleRow.bottomAnchor, constant: 10),
            fitnessRow.leadingAnchor.constraint(equalTo: lofiRow.leadingAnchor),
            fitnessRow.trailingAnchor.constraint(equalTo: lofiRow.trailingAnchor),

            socialRow.topAnchor.constraint(equalTo: fitnessRow.bottomAnchor, constant: 10),
            socialRow.leadingAnchor.constraint(equalTo: lofiRow.leadingAnchor),
            socialRow.trailingAnchor.constraint(equalTo: lofiRow.trailingAnchor),

            helpImage.topAnchor.constraint(equalTo: socialRow.bottomAnchor, constant: 30),
            helpImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            helpImage.widthAnchor.constraint(equalToConstant: 48),
            helpImage.heightAnchor.constraint(equalToConstant: 48),

            needHelpLabel.topAnchor.constraint(equalTo: helpImage.topAnchor),
            needHelpLabel.leadingAnchor.constraint(equalTo: helpImage.trailingAnchor, constant: 12),

            contactButton.topAnchor.constraint(equalTo: needHelpLabel.bottomAnchor, constant: 8),
            contactButton.leadingAnchor.constraint(equalTo: needHelpLabel.leadingAnchor),
            contactButton.widthAnchor.constraint(equalToConstant: 160),
            contactButton.heightAnchor.constraint(equalToConstant: 48),

            contactButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -30)
        ])
    }

}
