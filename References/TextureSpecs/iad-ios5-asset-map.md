# Archived iAd asset map — reconstruction notes

Source: <https://gist.github.com/cheeaun/1493781>

This archived stylesheet identifies the original Apple asset *names* and slicing behavior used by the iAd interface. It is useful evidence for what should be image-backed and how narrow resizable chrome was constructed. It does **not** authorize use of the referenced files.

## Relevant patterns

- `UINavigationBarDefaultBackground@2x.png`: background-size `1px 44px`.
- `UINavigationBarDefaultButton@2x.png`: horizontal border image; 10px cap on each side at @2x.
- `UINavigationBarDefaultBack@2x.png`: horizontal border image; 24px leading / 8px trailing cap at @2x.
- `UITableSelection@2x.png`: background-size `1px 43px`.
- Equivalent black, translucent, and pressed variants exist for navigation bars and buttons.

Use these relationships to make **new** assets, adjusted for current safe areas and accessibility.
