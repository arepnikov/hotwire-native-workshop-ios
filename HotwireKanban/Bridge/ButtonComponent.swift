import HotwireNative
import UIKit

final class ButtonComponent: BridgeComponent {
    nonisolated override static var name: String { "button" }

    private var barButtonItem: UIBarButtonItem?

    private var viewController: UIViewController? {
        delegate?.destination as? UIViewController
    }

    override func onReceive(message: Message) {
        let event = message.event

        switch event {
        case "connect":
            handleConnectEvent(message: message)
        default:
            print("ButtonComponent: Unknown event \(event)")
        }
    }

    private func handleConnectEvent(message: Message) {
        guard let data: MessageData = message.data() else { return }
        showToolbarButton(title: data.title)
    }

    private func showToolbarButton(title: String) {
        guard let viewController = viewController else { return }

        let action = UIAction { [weak self] _ in
            self?.performButtonClick()
        }

        barButtonItem = UIBarButtonItem(title: title, primaryAction: action)
        barButtonItem?.tintColor = UIColor(red: 1.0, green: 0.4, blue: 0.0, alpha: 1.0) // #FF6600

        viewController.navigationItem.rightBarButtonItem = barButtonItem
    }

    private func performButtonClick() {
        reply(to: "connect")
    }
}

private extension ButtonComponent {
    struct MessageData: Decodable {
        let title: String
    }
}
