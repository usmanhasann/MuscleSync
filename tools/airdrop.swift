// Opens the macOS AirDrop share panel with the given files attached, so you only pick the device.
// Usage: airdrop <file> [file...]   (compiled on demand by server.py)
import AppKit

final class AirDropSender: NSObject, NSApplicationDelegate, NSSharingServiceDelegate {
    let urls: [URL]
    init(urls: [URL]) { self.urls = urls }

    func applicationDidFinishLaunching(_ notification: Notification) {
        guard let service = NSSharingService(named: .sendViaAirDrop) else {
            fputs("AirDrop is not available on this Mac\n", stderr); exit(2)
        }
        guard service.canPerform(withItems: urls) else {
            fputs("AirDrop cannot send these files (is Wi-Fi/Bluetooth on?)\n", stderr); exit(3)
        }
        service.delegate = self
        NSApp.activate(ignoringOtherApps: true)
        service.perform(withItems: urls)
        // Safety net: never linger in the background if the panel is left open.
        DispatchQueue.main.asyncAfter(deadline: .now() + 900) { exit(0) }
    }

    func sharingService(_ sharingService: NSSharingService, didShareItems items: [Any]) { exit(0) }

    func sharingService(_ sharingService: NSSharingService, didFailToShareItems items: [Any], error: Error) {
        fputs("\(error.localizedDescription)\n", stderr); exit(1)
    }
}

let files = CommandLine.arguments.dropFirst().map { URL(fileURLWithPath: $0).absoluteURL.standardizedFileURL }
guard !files.isEmpty else { fputs("usage: airdrop <file>...\n", stderr); exit(64) }
let app = NSApplication.shared
app.setActivationPolicy(.accessory)
let sender = AirDropSender(urls: files)
app.delegate = sender
app.run()
