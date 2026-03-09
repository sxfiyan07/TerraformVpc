#!/bin/bash

# ─────────────────────────────────────────────────────────────
#   Installs Apache2 and deploys Living Parallax template
# ─────────────────────────────────────────────────────────────

# ── Step 1: Update package list ──────────────────────────────
echo "Updating package list..."
apt update -y

# ── Step 2: Install required packages ────────────────────────
echo "Installing zip, unzip, apache2, wget..."
apt install zip unzip apache2 wget -y

# ── Step 3: Start & enable Apache2 ───────────────────────────
echo "Starting Apache2 web server..."
systemctl start apache2
systemctl enable apache2   # auto-start on reboot

# ── Step 4: Download website template ────────────────────────
echo "Downloading Downloading Living Parallax template..."
wget https://www.tooplate.com/zip-templates/2150_living_parallax.zip

# ── Step 5: Unzip the template ────────────────────────────────
echo "Extracting template..."
unzip -o 2150_living_parallax.zip   # -o flag overwrites existing files

# ── Step 6: Deploy to Apache web root ────────────────────────
echo "Deploying template to /var/www/html/..."
cp -r 2150_living_parallax/* /var/www/html/

# ── Step 7: Restart Apache to apply changes ───────────────────
echo "Restarting Apache2..."
systemctl restart apache2

# ─────────────────────────────────────────────────────────────
echo "Deployment complete! Server is up and running."
# ─────────────────────────────────────────────────────────────