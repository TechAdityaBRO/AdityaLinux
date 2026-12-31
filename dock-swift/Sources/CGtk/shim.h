#include <gtk/gtk.h>
#include <gtk4-layer-shell/gtk4-layer-shell.h>

static inline void aditya_gtk_install_css_provider(void *raw_provider) {
    GtkCssProvider *provider = (GtkCssProvider *)raw_provider;
    GdkDisplay *display = gdk_display_get_default();
    if (display != NULL) {
        gtk_style_context_add_provider_for_display(
            display,
            GTK_STYLE_PROVIDER(provider),
            GTK_STYLE_PROVIDER_PRIORITY_APPLICATION
        );
    }
}
