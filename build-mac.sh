#!/bin/sh
# Run on a Mac, in the same folder as round_timer.py
cd "$(dirname "$0")" || exit 1
python3 -m venv .build || exit 1
.build/bin/pip install PySide6 pyinstaller pillow || exit 1
.build/bin/pyinstaller --noconfirm --windowed --name "Round Timer" \
    --osx-bundle-identifier com.lgstools.roundtimer \
    --icon icon.png --add-data "icon.png:." --add-data "LICENSE.txt:." \
    --add-data "LGPL-3.0.txt:." --add-data "GPL-3.0.txt:." round_timer.py || exit 1
mkdir -p "dist/Round Timer Download" || exit 1
rm -rf "dist/Round Timer Download/"*
ditto "dist/Round Timer.app" "dist/Round Timer Download/Round Timer.app" || exit 1
cp LICENSE.txt LGPL-3.0.txt GPL-3.0.txt "dist/Round Timer Download/" || exit 1
ditto -c -k --keepParent "dist/Round Timer Download" "RoundTimer-mac-$(uname -m).zip" || exit 1
echo "Done: RoundTimer-mac-$(uname -m).zip"
