import UIKit

/// YoutubeKu: the app's name at the top left of Home, where the YouTube app
/// shows its own: the mark (when the asset exists) and the name in bold.
final class BrandTitleView: UIView {
    private let markView = UIImageView()
    private let nameLabel = UILabel()

    override var intrinsicContentSize: CGSize {
        let name = nameLabel.intrinsicContentSize
        let mark: CGFloat = markView.isHidden ? 0 : 34
        return CGSize(width: name.width + mark, height: max(28, name.height))
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        markView.image = UIImage(named: "BrandMark")
        markView.contentMode = .scaleAspectFit
        markView.isHidden = markView.image == nil
        nameLabel.text = "YoutubeKu"
        nameLabel.font = UIFont.systemFont(ofSize: 20, weight: .heavy)
        let stack = UIStackView(arrangedSubviews: [markView, nameLabel])
        stack.axis = .horizontal
        stack.alignment = .center
        stack.spacing = 6
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)
        NSLayoutConstraint.activate([
            markView.widthAnchor.constraint(equalToConstant: 28),
            markView.heightAnchor.constraint(equalToConstant: 28),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor),
            stack.topAnchor.constraint(equalTo: topAnchor),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
        applyTheme()
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(applyTheme),
            name: ThemeManager.didChangeNotification,
            object: nil
        )
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    @objc
    private func applyTheme() {
        nameLabel.textColor = ThemeManager.shared.primaryText
    }
}
