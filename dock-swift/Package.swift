// swift-tools-version: 6.1
import PackageDescription

let package = Package(
    name: "AdityaDock",
    products: [
        .executable(name: "aditya-dock", targets: ["AdityaDock"])
    ],
    targets: [
        .systemLibrary(
            name: "CGtk",
            pkgConfig: "gtk4-layer-shell-0",
            providers: [.apt(["libgtk-4-dev", "libgtk4-layer-shell-dev"])]
        ),
        .executableTarget(name: "AdityaDock", dependencies: ["CGtk"])
    ]
)
