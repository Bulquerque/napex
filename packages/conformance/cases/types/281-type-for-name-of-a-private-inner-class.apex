// Type.forName of a private and of a public inner class, from inside its class and from another, outside a test.
Sb_TfHolder.lookInside();
Sb_TfLooker.look('other hidden', 'Sb_TfHolder.Hidden');
Sb_TfLooker.look('other shown', 'Sb_TfHolder.Shown');
Sb_TfLooker.look('other test hidden', 'Sb_TfTestHolder.Hidden');
Sb_TfLooker.look('other test shown', 'Sb_TfTestHolder.Shown');
