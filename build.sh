set -e
mkdir -p public/assets
cp index.html public/
for f in wallbox-visual.jpg energy-management-visual.jpg digital-twin-visual.jpg mobile-app-preview.jpg app-cost.jpg app-bracket.jpg app-tariff.jpg smartcharge-demo.mp4; do
  curl -fsSL -o "public/assets/$f" "https://smartcharge-website-vercel.vercel.app/assets/$f"
  # stop the build if an error page came back instead of media
  if head -c 15 "public/assets/$f" | grep -qi '<!doctype'; then echo "bad asset: $f"; exit 1; fi
done
cp sim-system.jpg sim-dashboard.jpg tower-concept.jpg public/assets/
cp assets/wallbox-hero.jpg public/assets/
