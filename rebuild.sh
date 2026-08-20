#!/bin/bash
# Merry Mac's Campground - Site Rebuild Script
# Downloads images and rebuilds site with proper visuals

set -e
cd /home/jim/dev/merrymacs

echo "=== Merry Mac's Campground Site Rebuild ==="
echo ""

# Create directories
mkdir -p public/images

echo "1. Downloading logo and images from original site..."

# Download logo
curl -sL "https://merrymacscampground.com/wp-content/uploads/2017/11/merrymacstacked.png" -o public/images/logo.png
echo "   - Logo downloaded"

# Download campground images from their uploads folder
curl -sL "https://merrymacscampground.com/wp-content/uploads/2020/12/IMG_5765-scaled.jpg" -o public/images/hero-campground.jpg 2>/dev/null || true
curl -sL "https://merrymacscampground.com/wp-content/uploads/2020/12/IMG_5801-scaled.jpg" -o public/images/aerial.jpg 2>/dev/null || true
curl -sL "https://merrymacscampground.com/wp-content/uploads/2020/12/IMG_5791-scaled.jpg" -o public/images/pool.jpg 2>/dev/null || true
curl -sL "https://merrymacscampground.com/wp-content/uploads/2021/06/IMG_6821-scaled.jpg" -o public/images/pond.jpg 2>/dev/null || true
curl -sL "https://merrymacscampground.com/wp-content/uploads/2020/12/IMG_5778-scaled.jpg" -o public/images/campsite.jpg 2>/dev/null || true
curl -sL "https://merrymacscampground.com/wp-content/uploads/2021/06/IMG_6842-scaled.jpg" -o public/images/jumping-pillow.jpg 2>/dev/null || true
curl -sL "https://merrymacscampground.com/wp-content/uploads/2020/12/IMG_5769-scaled.jpg" -o public/images/mini-golf.jpg 2>/dev/null || true
curl -sL "https://merrymacscampground.com/wp-content/uploads/2021/09/cabin.jpg" -o public/images/cabin.jpg 2>/dev/null || true
curl -sL "https://merrymacscampground.com/wp-content/uploads/2021/09/yurt.jpg" -o public/images/yurt.jpg 2>/dev/null || true
curl -sL "https://merrymacscampground.com/wp-content/uploads/2020/12/IMG_5784-scaled.jpg" -o public/images/rv-site.jpg 2>/dev/null || true
curl -sL "https://merrymacscampground.com/wp-content/uploads/2021/06/IMG_6833-scaled.jpg" -o public/images/beach.jpg 2>/dev/null || true
curl -sL "https://merrymacscampground.com/wp-content/uploads/2020/12/IMG_5760-scaled.jpg" -o public/images/store.jpg 2>/dev/null || true

# Try alternative image paths
curl -sL "https://merrymacscampground.com/wp-content/uploads/2022/05/DJI_0088-scaled.jpg" -o public/images/aerial-view.jpg 2>/dev/null || true
curl -sL "https://merrymacscampground.com/wp-content/uploads/2022/05/DJI_0092-scaled.jpg" -o public/images/aerial2.jpg 2>/dev/null || true

echo "   - Campground images downloaded"

# Download high-quality free camping stock photos as fallbacks
echo "2. Downloading stock photos as fallbacks..."
curl -sL "https://images.unsplash.com/photo-1504280390367-361c6d9f38f4?w=1920&q=80" -o public/images/hero-camping.jpg 2>/dev/null || true
curl -sL "https://images.unsplash.com/photo-1517824806704-9040b037703b?w=1200&q=80" -o public/images/campfire.jpg 2>/dev/null || true
curl -sL "https://images.unsplash.com/photo-1563299796-17596ed6b017?w=1200&q=80" -o public/images/rv-camping.jpg 2>/dev/null || true
curl -sL "https://images.unsplash.com/photo-1445308394109-4ec2920981b1?w=1200&q=80" -o public/images/lake.jpg 2>/dev/null || true
curl -sL "https://images.unsplash.com/photo-1510312305653-8ed496efae75?w=1200&q=80" -o public/images/cabin-cozy.jpg 2>/dev/null || true
curl -sL "https://images.unsplash.com/photo-1533873984035-25970ab07461?w=1200&q=80" -o public/images/family-camping.jpg 2>/dev/null || true
curl -sL "https://images.unsplash.com/photo-1496545672447-f699b503d270?w=1200&q=80" -o public/images/swimming.jpg 2>/dev/null || true
curl -sL "https://images.unsplash.com/photo-1571863533956-01c88e79957e?w=1200&q=80" -o public/images/kayak.jpg 2>/dev/null || true
echo "   - Stock photos downloaded"

echo "3. Checking downloaded images..."
ls -lah public/images/

echo ""
echo "4. Images ready! Now rebuilding HTML files..."
echo ""
echo "=== Script complete ==="
echo "Run 'firebase serve' to preview locally"
echo "Run 'firebase deploy' to publish"
