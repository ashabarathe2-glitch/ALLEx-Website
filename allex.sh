#!/data/data/com.termux/files/usr/bin/bash

cd "$HOME/ALLEx-Website" || exit 1

while true; do
  clear
  echo "================================"
  echo "       ALLEx CONTROL CENTER"
  echo "================================"
  echo "1. Website status"
  echo "2. Check website files"
  echo "3. Check live website"
  echo "4. Upload changes to GitHub"
  echo "5. Exit"
  echo "================================"
  read -rp "Choose option (1-5): " choice

  case "$choice" in
    1)
      git status
      read -rp "Press Enter to continue..."
      ;;
    2)
      echo "Checking JavaScript..."
      node --check script.js
      echo "Checking HTML and SEO files..."
      for f in index.html style.css script.js sitemap.xml robots.txt; do
        if [ -s "$f" ]; then
          echo "OK: $f"
        else
          echo "MISSING or EMPTY: $f"
        fi
      done
      git diff --check
      read -rp "Press Enter to continue..."
      ;;
    3)
      echo "Checking live website..."
      curl -L -s -o /dev/null -w "Website HTTP: %{http_code}\n" \
        https://ashabarathe2-glitch.github.io/ALLEx-Website/
      curl -L -s -o /dev/null -w "Sitemap HTTP: %{http_code}\n" \
        https://ashabarathe2-glitch.github.io/ALLEx-Website/sitemap.xml
      read -rp "Press Enter to continue..."
      ;;
    4)
      echo "Running checks..."
      node --check script.js || { echo "JavaScript check failed."; read -rp "Enter..."; continue; }
      git diff --check || { echo "Git check failed."; read -rp "Enter..."; continue; }

      git add index.html style.css script.js README.md sitemap.xml robots.txt \
        googlef02cfcde6df8df1e.html allex.sh .gitignore

      if git diff --cached --quiet; then
        echo "No changes to upload."
      else
        read -rp "Upload these changes to GitHub? (yes/no): " confirm
        if [ "$confirm" = "yes" ]; then
          git commit -m "Update ALLEx website"
          git push origin main
        else
          git reset
          echo "Upload cancelled."
        fi
      fi
      read -rp "Press Enter to continue..."
      ;;
    5)
      exit 0
      ;;
    *)
      echo "Invalid option."
      sleep 1
      ;;
  esac
done
