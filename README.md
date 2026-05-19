# StoneProxy Build-Ready iOS Project

This is a clean native iOS project template for Codemagic/Xcode.

Bundle IDs:

- App: `proxy.st.if`
- Packet Tunnel extension: `proxy.st.if.PacketTunnel`

## Build with Codemagic

1. Push this folder to GitHub.
2. Connect the repo in Codemagic.
3. Add App Store Connect integration named `codemagic`.
4. Add environment group `appstore_credentials`.
5. Add `CERTIFICATE_PRIVATE_KEY`.
6. Run workflow `ios-release`.

Codemagic will generate the Xcode project with XcodeGen, sign it, and export an
IPA artifact if your Apple Developer account has the required Network Extension
entitlement.

## Important

Device-wide proxy/VPN requires Apple's Network Extension entitlement. Without it,
Apple signing will fail or iOS will refuse the VPN capability.
