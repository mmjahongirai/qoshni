import 'dart:js_interop';

@JS('window.location.assign')
external void _assign(String url);

/// Leaves the app for [link], in the same tab so no pop-up blocker stops it.
bool openLink(Uri link) {
  _assign(link.toString());
  return true;
}
