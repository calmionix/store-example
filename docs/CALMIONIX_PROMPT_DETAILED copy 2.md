# PROMPT.md
# CALMIONIX SMP FULL IMPLEMENTATION SPEC

## DO NOT
- Do not create landing page.
- Do not create fake ranks.
- Do not create fake tags.
- Do not generate AI images.
- Do not use placeholder screenshots.

## SERVER DATA
Name: Calmionix SMP
Subtitle: Earth SMP • Custom Enchant • Survival Economy
IP: calmionix.id
Port: 19132
Map: map.calmionix.id
WhatsApp: 082130570915

## REQUIRED ROUTES
/
/features
/faq
/gallery
/ranks
/ranks/adventure
/ranks/explorer
/ranks/hero
/ranks/noble
/ranks/king
/ranks/mythic
/ranks/eternal
/ranks/comparison
/tags
/vote
/store
/cart
/checkout
/qris
/admin/login
/admin

## STATUS API
https://api.mcsrvstat.us/3/calmionix.id:19132

Display:
Online
Players
Version
MOTD

## MAP
Map button opens:
https://map.calmionix.id
new tab.

## FEATURES
AH
Bank
Bounty
Custom Enchant
Claim Land
Daily Quest
Daily Reward
Warp Gacha
Jobs
Playtime Reward
PWarp
Player Shop GUI
Quick Shop
Rank
RTP
Sethome
Shop
Smart Spawner
Skill
Starter Kits
TPA
Tags
Warp PvP
Warp AFK
/back
/discord
/menu
/store
/vote
/warps

## RANKS
Adventure Rp15.000
Explorer Rp35.000
Hero Rp75.000
Noble Rp125.000
King Rp200.000
Mythic Rp350.000
Eternal Rp500.000

Implement exact benefits provided by owner.

## TAGS
Cool 5000
Pro 7000
Lucky 9000
Rich 10000
Royal 12000
Shadow 15000
Phantom 17000
Frost 20000
Inferno 22000
Venom 25000
Titan 27000
Dragon 30000
Reaper 32000
Mythic 35000
Divine 37000
Celestial 40000
Immortal 42000
Supreme 45000
Eclipse 47000
LEGEND 50000

## STORE FLOW
Add To Cart
Cart
Checkout
QRIS
WhatsApp

## CHECKOUT FIELDS
Gamertag required.
Platform required.
Java or Bedrock.
Discord optional.
Notes optional.

## WHATSAPP TEMPLATE
Products
Total
Gamertag
Platform
Discord
Notes

## ADMIN
Default email:
calmionix@gmail.com

Password:
Created during first setup.

Modules:
Dashboard
Media Manager
Gallery Manager
Rank Manager
Tag Manager
FAQ Manager
Store Manager
QRIS Manager
Settings
SEO Manager

## DATABASE TABLES
users
products
ranks
tags
orders
order_items
gallery_images
faq_entries
settings
qris_assets

## IMAGE POLICY
Initial assets:
- Logo
- QRIS

Everything else uploaded through admin.

## TESTING
Must verify:
Admin login
Admin logout
CRUD operations
Image upload
Cart
Checkout
WhatsApp
API
Responsive
Build success
No TypeScript errors

Project not complete until all tests pass.
