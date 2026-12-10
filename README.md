<p align="center">
  <img src="https://raw.githubusercontent.com/PlaygroundLoader/assets/refs/heads/main/logo.svg" width="128" height="128" style="border-radius: 22%;" alt="pwnsh">
</p>

<h1 align="center">PlayLoader</h1>
<p align="center">Install SideStore through a Swift Playgrounds app with NO computer!</p>


## What is this?

PlayLoader is a Swift Playgrounds app that lets you install [SideStore](https://sidestore.io) on your iPhone or iPad. It takes advantage of Swift Playgrounds' ability to run code on-device to handle the installation process without needing a Mac or PC.

## Requirements

- iPad running iOS 16.0 or later (iPhone is unsupported until we come up with an iPhone install method)
- Swift Playgrounds 4.0 or later 

## How to use

1. Download the swift package from [Releases](https://github.com/PlayLoader/PlayLoader/releases)
2. [Download WireGuard](https://apps.apple.com/us/app/localdevvpn/id6755608044) and the [SideStore .conf file](https://apps.apple.com/us/app/wireguard/id1441195209) (required for sign in and SideStore installation)
3. Import the .conf file into WireGuard and start the VPN
4. Open the app in Swift Playgrounds
5. Run the app to install SideStore
6. Follow the on-screen instructions
**Once installed, you will be able to install ANY app through the SideStore app whenever!**

## Credits

- [SideStore](https://sidestore.io) the app store this project installs
- [Swift Playgrounds](https://www.apple.com/swift/playgrounds/)  Apple's Swift compiler the app runs in

## License

This project is licensed under the [GNU Affero General Public License v3.0](LICENSE).
