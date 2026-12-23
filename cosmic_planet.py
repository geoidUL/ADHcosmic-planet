#!/usr/bin/env python3
"""ADHcosmic-planet in propria fereastra (GTK + WebKitGTK), fara browser."""
import os
import signal
import sys
from pathlib import Path

try:
    import gi
    gi.require_version("Gtk", "3.0")
    gi.require_version("Gdk", "3.0")
    gi.require_version("WebKit2", "4.1")
    from gi.repository import Gdk, GLib, Gtk, WebKit2
except (ImportError, ValueError) as err:
    sys.exit(f"Lipsesc dependinte: {err}\n"
             "Arch: sudo pacman -S --needed python-gobject webkit2gtk-4.1 gst-plugins-good")

ROOT = Path(__file__).resolve().parent
INDEX = ROOT / "game" / "index.html"
DATA = Path(os.environ.get("XDG_DATA_HOME") or Path.home() / ".local/share") / "cosmic-planet-save"


def main():
    if not INDEX.is_file():
        sys.exit(f"Nu gasesc {INDEX}")
    GLib.set_prgname("CosmicPlanet")
    GLib.set_application_name("ADHcosmic-planet")
    DATA.mkdir(parents=True, exist_ok=True)

    # salvarea jocului (localStorage) ramane pe disc intre porniri
    manager = WebKit2.WebsiteDataManager(base_data_directory=str(DATA),
                                         base_cache_directory=str(DATA / "cache"))
    context = WebKit2.WebContext.new_with_website_data_manager(manager)
    view = WebKit2.WebView.new_with_context(context)

    settings = view.get_settings()
    settings.set_enable_webaudio(True)
    settings.set_media_playback_requires_user_gesture(False)
    settings.set_allow_file_access_from_file_urls(True)

    bg = Gdk.RGBA()
    bg.parse("#050816")
    view.set_background_color(bg)
    view.connect("context-menu", lambda *_: True)  # fara meniu de browser

    window = Gtk.Window(title="ADHcosmic-planet")
    window.set_default_size(1280, 760)
    icon = ROOT / "assets" / "icon.png"
    if icon.is_file():
        window.set_icon_from_file(str(icon))

    full = [False]

    def on_key(_widget, event):
        if event.keyval != Gdk.KEY_F11:
            return False
        full[0] = not full[0]
        window.fullscreen() if full[0] else window.unfullscreen()
        return True

    window.connect("key-press-event", on_key)
    closing = [False]

    def finish(*_):
        window.destroy()
        return False

    def on_close(*_):
        if not closing[0]:
            closing[0] = True
            # salveaza, apoi inchide; limita de 2 s daca pagina nu raspunde
            view.run_javascript("window.CP_AUTOSAVE && window.CP_AUTOSAVE()", None,
                                lambda *_: GLib.timeout_add(200, finish))
            GLib.timeout_add(2000, finish)
        return True

    window.connect("delete-event", on_close)
    window.connect("destroy", Gtk.main_quit)
    for sig in (signal.SIGINT, signal.SIGTERM):
        GLib.unix_signal_add(GLib.PRIORITY_DEFAULT, sig, on_close)
    window.add(view)
    view.load_uri(INDEX.as_uri())
    window.show_all()
    view.grab_focus()
    Gtk.main()


if __name__ == "__main__":
    main()
