import HotwireNative
import UIKit

final class FormComponent: BridgeComponent {
    nonisolated override static var name: String { "form" }

    private var submitBarButtonItem: UIBarButtonItem?

    private var viewController: UIViewController? {
        delegate?.destination as? UIViewController
    }

    override func onReceive(message: Message) {
        let event = message.event

        switch event {
        case "connect":
            handleConnectEvent(message: message)
        case "submitEnabled":
            handleSubmitEnabled()
        case "submitDisabled":
            handleSubmitDisabled()
        default:
            print("FormComponent: Unknown event \(event)")
        }
    }

    private func handleConnectEvent(message: Message) {
        guard let data: MessageData = message.data() else { return }
        showToolbarButton(title: data.submitTitle)
    }

    private func showToolbarButton(title: String) {
        guard let viewController = viewController else { return }

        let action = UIAction { [weak self] _ in
            self?.performSubmit()
        }

        submitBarButtonItem = UIBarButtonItem(title: title, primaryAction: action)
        submitBarButtonItem?.tintColor = UIColor(red: 1.0, green: 0.4, blue: 0.0, alpha: 1.0) // #FF6600

        viewController.navigationItem.rightBarButtonItem = submitBarButtonItem
    }

    private func handleSubmitEnabled() {
        submitBarButtonItem?.isEnabled = true
    }

    private func handleSubmitDisabled() {
        submitBarButtonItem?.isEnabled = false
    }

    private func performSubmit() {
        reply(to: "connect")
    }
}

private extension FormComponent {
    struct MessageData: Decodable {
        let submitTitle: String
    }
}
