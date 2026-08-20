#!/bin/bash
cd /home/jim/dev/merrymacs/public/images

# Remove old stock images
rm -f hero-camping.jpg rv-camping.jpg cabin-cozy.jpg tent-camping.jpg
rm -f swimming.jpg campfire.jpg mini-golf.jpg jumping-pillow.jpg
rm -f lake.jpg family-camping.jpg kayak.jpg

echo "Downloading actual campground images..."

# Drone overview photos (great for hero/headers)
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/10/August-2025-Drone-Photos-13.jpg" -o hero-camping.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/10/August-2025-Drone-Photos-10.jpg" -o aerial-view.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/10/August-2025-Drone-Photos-12.jpg" -o aerial-pool.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/10/August-2025-Drone-Photos-14.jpg" -o campground-aerial.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/10/August-2025-Drone-Photos-34.jpg" -o grounds-overview.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/10/August-2025-Drone-Photos-21.jpg" -o lake.jpg

# Campfire/bonfire
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/10/bonfire.png" -o campfire.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/10/bonfire2.png" -o bonfire.jpg

# Cabin/cottage interior and exterior
curl -sL "https://merrymacscampground.com/wp-content/uploads/2024/06/outside-scaled.jpg" -o cabin-cozy.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2024/06/living-room.jpg" -o cabin-living.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2024/06/master-bedroom.jpg" -o cabin-bedroom.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2024/06/kitchen.jpg" -o cabin-kitchen.jpg

# RV/Camper sites
curl -sL "https://merrymacscampground.com/wp-content/uploads/2022/09/Schaffner-camper-8-scaled.jpg" -o rv-camping.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2022/09/Schaffner-camper-5-scaled.jpg" -o rv-site.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2022/10/Camper-14.jpg" -o rv-parked.jpg

# Family/group photos
curl -sL "https://merrymacscampground.com/wp-content/uploads/2023/04/Family-Pic-2023-scaled.jpg" -o family-camping.jpg

# Events and themed weekends
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/11/events.jpg" -o events.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2026/04/Themed-Weekends-2026.jpeg" -o themed-weekends.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/01/Halloween1-scaled.jpg" -o halloween.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/01/christmas-in-july-scaled.jpg" -o christmas-july.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/01/4th-of-july.jpg" -o fourth-july.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/01/fathers-day-scaled.jpg" -o fathers-day.jpg

# Water activities/swimming
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/01/water-wars-scaled.jpg" -o swimming.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/01/water-wars2.jpg" -o water-fun.jpg

# E-bikes
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/01/ebike.png" -o ebike.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2025/01/ebikes_2.png" -o kayak.jpg

# Golf cart
curl -sL "https://merrymacscampground.com/wp-content/uploads/2023/12/golf-cart.png" -o golf-cart.jpg

# Wagon/covered wagon rentals
curl -sL "https://merrymacscampground.com/wp-content/uploads/2022/12/Wagon1-scaled.jpg" -o wagon.jpg

# Additional cabin/yurt images
curl -sL "https://merrymacscampground.com/wp-content/uploads/2022/11/IMG_7412-scaled.jpg" -o yurt.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2022/11/IMG_7409-scaled.jpg" -o yurt-interior.jpg

# More seasonal/campsite images
curl -sL "https://merrymacscampground.com/wp-content/uploads/2023/03/525.10.jpg" -o campsite-1.jpg
curl -sL "https://merrymacscampground.com/wp-content/uploads/2023/03/525.11.jpg" -o campsite-2.jpg

# Pool area
curl -sL "https://merrymacscampground.com/wp-content/uploads/2022/08/IMG_7891.jpg" -o pool.jpg

echo "Done downloading images!"
ls -la
