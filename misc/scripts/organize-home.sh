#!/bin/bash
# Smart Home Directory Organizer

HOME_DIR="/home/jan"
echo "🧹 Organizing $HOME_DIR..."
cd "$HOME_DIR"

# Create directories
mkdir -p Documents/{notes,pdfs,text-files} Pictures/misc Videos Downloads/{archives,installers} Archives/bash-history

# Organize notes
mv jan* feb* mar* apr* may* Documents/notes/ 2>/dev/null || true

# Organize images  
mv *.jpg *.png *.webp *.gif Pictures/misc/ 2>/dev/null || true

# Organize videos
mv *.mp4 Videos/ 2>/dev/null || true

# Organize PDFs
mv *.pdf Documents/pdfs/ 2>/dev/null || true

# Organize archives
mv *.zip *.tar.gz *.7z Downloads/archives/ 2>/dev/null || true

# Organize installers
mv *.jar *.AppImage Downloads/installers/ 2>/dev/null || true

# Organize bash histories
mv .bash_history-* Archives/bash-history/ 2>/dev/null || true

echo "✅ Done! Check ~/Documents, ~/Pictures, ~/Videos"
