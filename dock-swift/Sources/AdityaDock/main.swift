import CGtk
import Glibc

private struct DockEntry {
    let title: String
    let tooltip: String
}

private let entries = [
    DockEntry(title: "Files", tooltip: "Open the Thunar file manager"),
    DockEntry(title: "Terminal", tooltip: "Open Kitty terminal"),
    DockEntry(title: "PGlove", tooltip: "Open the PGlove browser"),
    DockEntry(title: "Search", tooltip: "Search applications with Hyprlauncher"),
    DockEntry(title: "Settings", tooltip: "Open appearance settings")
]

@_cdecl("aditya_dock_clicked")
func adityaDockClicked(_ instance: UnsafeMutableRawPointer?, _ userData: UnsafeMutableRawPointer?) {
    guard let instance else { return }
    let button = instance.assumingMemoryBound(to: GtkButton.self)
    guard let rawLabel = gtk_button_get_label(button) else { return }

    let command: String
    switch String(cString: rawLabel) {
    case "Files": command = "thunar"
    case "Terminal": command = "kitty"
    case "PGlove": command = "pglove"
    case "Search": command = "hyprlauncher"
    case "Settings": command = "nwg-look"
    default: return
    }

    var error: UnsafeMutablePointer<GError>?
    if g_spawn_command_line_async(command, &error) == 0 {
        let message = error.map { String(cString: $0.pointee.message) } ?? "unknown launch error"
        print("Aditya Dock: could not launch \(command): \(message)")
        if let error { g_error_free(error) }
    }
}

private func installStyles() {
    let provider = gtk_css_provider_new()
    let css = """
    window.aditya-dock { background: transparent; }
    box.aditya-dock-surface {
      background: linear-gradient(145deg, rgba(42, 34, 62, 0.96), rgba(17, 20, 36, 0.94));
      border: 1px solid rgba(221, 204, 255, 0.30);
      border-top-color: rgba(255, 255, 255, 0.50);
      border-radius: 23px;
      padding: 9px 12px;
    }
    button.aditya-dock-button {
      color: #f6f0ff;
      background: transparent;
      border: 1px solid transparent;
      border-radius: 15px;
      min-width: 82px;
      min-height: 48px;
      padding: 7px 10px;
      font-weight: 600;
      transition: background 160ms ease, border-color 160ms ease;
    }
    button.aditya-dock-button:hover {
      background: linear-gradient(135deg, rgba(227, 75, 104, 0.34), rgba(140, 107, 206, 0.32));
      border-color: rgba(237, 85, 117, 0.55);
    }
    button.aditya-dock-button:focus-visible {
      outline: 2px solid #ed5575;
      outline-offset: 2px;
    }
    """
    css.withCString { data in
        gtk_css_provider_load_from_string(provider, data)
    }
    aditya_gtk_install_css_provider(UnsafeMutableRawPointer(provider))
    g_object_unref(UnsafeMutableRawPointer(provider))
}

@_cdecl("aditya_dock_activate")
func adityaDockActivate(
    _ application: UnsafeMutablePointer<GtkApplication>?,
    _ userData: UnsafeMutableRawPointer?
) {
    guard let application else { return }

    installStyles()
    guard let widget = gtk_application_window_new(application) else {
        print("Aditya Dock: could not create application window.")
        return
    }
    let window = UnsafeMutableRawPointer(widget).assumingMemoryBound(to: GtkWindow.self)
    gtk_window_set_title(window, "Aditya Dock")
    gtk_window_set_decorated(window, 0)
    gtk_window_set_resizable(window, 0)
    gtk_window_set_default_size(window, 510, 76)
    gtk_widget_add_css_class(widget, "aditya-dock")

    if gtk_layer_is_supported() != 0 {
        gtk_layer_init_for_window(window)
        gtk_layer_set_namespace(window, "aditya-dock")
        gtk_layer_set_layer(window, GTK_LAYER_SHELL_LAYER_TOP)
        gtk_layer_set_anchor(window, GTK_LAYER_SHELL_EDGE_BOTTOM, 1)
        gtk_layer_set_margin(window, GTK_LAYER_SHELL_EDGE_BOTTOM, 16)
        gtk_layer_set_exclusive_zone(window, 0)
        gtk_layer_set_keyboard_mode(window, GTK_LAYER_SHELL_KEYBOARD_MODE_NONE)
    }

    guard let boxWidget = gtk_box_new(GTK_ORIENTATION_HORIZONTAL, 7) else {
        print("Aditya Dock: could not create dock container.")
        return
    }
    let dockBox = UnsafeMutableRawPointer(boxWidget).assumingMemoryBound(to: GtkBox.self)
    gtk_widget_add_css_class(boxWidget, "aditya-dock-surface")
    gtk_box_set_homogeneous(dockBox, 1)

    let clickCallback = unsafeBitCast(
        adityaDockClicked as @convention(c) (UnsafeMutableRawPointer?, UnsafeMutableRawPointer?) -> Void,
        to: GCallback.self
    )

    for entry in entries {
        let button = gtk_button_new_with_label(entry.title)
        gtk_widget_add_css_class(button, "aditya-dock-button")
        gtk_widget_set_tooltip_text(button, entry.tooltip)
        g_signal_connect_data(
            UnsafeMutableRawPointer(button),
            "clicked",
            clickCallback,
            nil,
            nil,
            G_CONNECT_DEFAULT
        )
        gtk_box_append(dockBox, button)
    }

    gtk_window_set_child(window, boxWidget)
    gtk_window_present(window)
}

let application = gtk_application_new("in.aditya.linux.dock", G_APPLICATION_DEFAULT_FLAGS)
guard let application else {
    print("Aditya Dock: failed to create GTK application.")
    exit(1)
}

let activateCallback = unsafeBitCast(
    adityaDockActivate as @convention(c) (UnsafeMutablePointer<GtkApplication>?, UnsafeMutableRawPointer?) -> Void,
    to: GCallback.self
)
g_signal_connect_data(
    UnsafeMutableRawPointer(application),
    "activate",
    activateCallback,
    nil,
    nil,
    G_CONNECT_DEFAULT
)

let status = application.withMemoryRebound(to: GApplication.self, capacity: 1) { baseApplication in
    g_application_run(baseApplication, Int32(CommandLine.argc), CommandLine.unsafeArgv)
}
g_object_unref(UnsafeMutableRawPointer(application))
exit(status)
