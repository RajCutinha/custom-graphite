# Herdr Graphite

Herdr Desktop's dark "graphite" theme for VS Code. The colors were read from
Herdr's `themes()` API. The syntax colors use the same mapping as Herdr's Files
preview: keyword=ansi5, string=ansi2, function=ansi4, type=ansi3,
number=ansi1, constant=ansi6.

The active tab shares the editor surface, while inactive tabs and the sidebar
sit on the darker window background. Teal badges echo Herdr's workspace icons.
Comments use the brighter graphite gray so they remain legible on the editor surface.

On VS Code versions with Modern UI, the Connected tab style gives the active
tab rounded shoulders that join the editor. To match Herdr's tab bar, enable
`workbench.experimental.modernUI`, select `connected` for
`workbench.experimental.modernUIEditorTabStyle`, and enable
`workbench.editor.newTabButton` for the plus button.

Rebuild with `./build.sh`, which writes `herdr-graphite-<version>.vsix`.
