import NetworkExtension
import SwiftUI

struct ContentView: View {
    @State private var host = "127.0.0.1"
    @State private var port = "8080"
    @State private var status = "Not configured"

    var body: some View {
        NavigationView {
            Form {
                Section("Proxy") {
                    TextField("Host", text: $host)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                    TextField("Port", text: $port)
                        .keyboardType(.numberPad)
                }

                Section {
                    Button("Save VPN Profile") {
                        saveProfile()
                    }
                    Button("Start") {
                        startTunnel()
                    }
                    Button("Stop") {
                        stopTunnel()
                    }
                }

                Section("Status") {
                    Text(status)
                }
            }
            .navigationTitle("Stone Proxy")
        }
    }

    private func saveProfile() {
        NETunnelProviderManager.loadAllFromPreferences { managers, error in
            if let error {
                status = "Load failed: \(error.localizedDescription)"
                return
            }

            let manager = managers?.first ?? NETunnelProviderManager()
            let tunnel = NETunnelProviderProtocol()
            tunnel.providerBundleIdentifier = "proxy.st.if.PacketTunnel"
            tunnel.serverAddress = host
            tunnel.providerConfiguration = [
                "proxyHost": host,
                "proxyPort": Int(port) ?? 8080
            ]

            manager.localizedDescription = "Stone Proxy"
            manager.protocolConfiguration = tunnel
            manager.isEnabled = true
            manager.saveToPreferences { error in
                status = error == nil ? "Profile saved" : "Save failed: \(error!.localizedDescription)"
            }
        }
    }

    private func startTunnel() {
        NETunnelProviderManager.loadAllFromPreferences { managers, error in
            if let error {
                status = "Load failed: \(error.localizedDescription)"
                return
            }

            guard let manager = managers?.first else {
                status = "Save profile first"
                return
            }

            do {
                try manager.connection.startVPNTunnel()
                status = "Starting"
            } catch {
                status = "Start failed: \(error.localizedDescription)"
            }
        }
    }

    private func stopTunnel() {
        NETunnelProviderManager.loadAllFromPreferences { managers, _ in
            managers?.first?.connection.stopVPNTunnel()
            status = "Stopped"
        }
    }
}
