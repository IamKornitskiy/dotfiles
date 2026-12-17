// Work around Resolve's project manager being parented to an unmapped Qt window.
#include <X11/Xatom.h>
#include <X11/Xlib.h>
#include <X11/Xutil.h>
#include <stdbool.h>
#include <string.h>
#include <unistd.h>

static int ignore_disappeared_window(Display *display, XErrorEvent *event) {
    (void)display;
    (void)event;
    return 0;
}

static bool is_project_manager(Display *d, Window w) {
    Window parent;
    XWindowAttributes child, owner;
    if (!XGetTransientForHint(d, w, &parent) || !parent ||
        !XGetWindowAttributes(d, w, &child) || child.map_state != IsViewable ||
        !XGetWindowAttributes(d, parent, &owner) || owner.map_state != IsUnmapped ||
        owner.width != 1 || owner.height != 1)
        return false;
    XClassHint hint = {0};
    if (!XGetClassHint(d, w, &hint)) return false;
    bool matches = hint.res_class && !strcmp(hint.res_class, "resolve");
    XFree(hint.res_name);
    XFree(hint.res_class);
    if (!matches) return false;

    Atom type;
    int format;
    unsigned long count, remaining;
    unsigned char *name = NULL;
    XGetWindowProperty(d, w, XInternAtom(d, "_NET_WM_NAME", False), 0, 256,
                       False, XInternAtom(d, "UTF8_STRING", False),
                       &type, &format, &count, &remaining, &name);
    matches = name && format == 8 && (!strcmp((char *)name, "Менеджер проектов") ||
                                      !strcmp((char *)name, "Project Manager"));
    XFree(name);
    return matches;
}

int main(void) {
    Display *d = XOpenDisplay(NULL);
    if (!d) return 1;
    XSetErrorHandler(ignore_disappeared_window);
    for (int attempt = 0; attempt < 240; attempt++) {
        Window root, parent, *children = NULL;
        unsigned int count = 0;
        if (XQueryTree(d, DefaultRootWindow(d), &root, &parent, &children, &count)) {
            for (unsigned int i = 0; i < count; i++) {
                Window w = children[i];
                if (!is_project_manager(d, w)) continue;
                XDeleteProperty(d, w, XA_WM_TRANSIENT_FOR);
                XUnmapWindow(d, w);
                XSync(d, False);
                usleep(250000);
                XMapRaised(d, w);
                XSync(d, False);
                XFree(children);
                XCloseDisplay(d);
                return 0;
            }
            XFree(children);
        }
        usleep(500000);
    }
    XCloseDisplay(d);
    return 0;
}
