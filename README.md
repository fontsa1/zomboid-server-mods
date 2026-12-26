# Joining our Zomboid server: mod setup

Do these once, in order. It takes a while the first time, mostly waiting for Steam to download the mods.

## 1. Subscribe to the mod collection

1. Open the collection on Steam: <https://steamcommunity.com/sharedfiles/filedetails/?id=3857555024>
2. Click **Subscribe to all**.
3. Open Steam's **Downloads** page and wait until every Project Zomboid download has finished. There are over 200 mods, so this can take a while.

If you were subscribed to **Viewpoint - Roofs (WIP)**, **Viewpoint - Physics & Collision** or any **Tomb's** mods, unsubscribe from them. The server doesn't use them any more.

## 2. Install our own mods

Seven mods aren't on the Workshop. They all come in **Zomboid Server Mods.zip**.

1. Close Project Zomboid.
2. Open `C:\Users\<your name>\Zomboid\mods\`. If it doesn't exist, start the game once, close it, and look again.
3. If you've installed our mods before, delete the old folders with the names below, and `ViewpointMaskFix` if you have it.
4. Unzip the file and copy these seven folders into `mods`:

   | Folder | What it does |
   |---|---|
   | `IHateStuartLittleB42` | Stuart Little mod, updated for this version of the game |
   | `PropaneAndSheets` | Refill propane tanks at pumps, sew sheets from rags |
   | `RepairMoreClothing` | Repair about 400 more garments |
   | `ServerFixes` | Fixes for other mods on the server |
   | `ViewpointZombieFix` | Fixes zombies with missing heads or skin in Viewpoint |
   | `FenceLungeCrashFix` | Stops a crash when a zombie lunges over a fence |
   | `SmoothLandLoading` | Reduces stutter while driving |

Each folder must sit directly inside `mods`, for example `mods\ServerFixes`, not `mods\Zomboid Server Mods\ServerFixes`.

## 3. Give the game more memory

With this many mods the game runs out of memory and crashes at its default setting.

1. In Steam, right-click **Project Zomboid** → **Manage** → **Browse local files**.
2. Open `ProjectZomboid64.json` in Notepad.
3. Change `-Xmx3072m` to:
   - `-Xmx8192m` if your PC has 32 GB of RAM or more
   - `-Xmx6144m` if it has 16 GB
4. Save.

Steam can reset this after a game update or **Verify integrity**. If the crash comes back, check this file again.

## 4. Turn on texture compression

**Options** → **Display** → **Texture compression** → **On**, then restart the game. It cuts memory use a lot and speeds up loading.

## 5. Turn on the main menu mods

Start the game and open **Mods**. Turn on at least these:

- **ZombieBuddy**
- **Viewpoint**
- **Viewpoint Zombie Fix**
- **Fence Lunge Crash Fix**
- **Smooth Land Loading** (optional, but it helps with stutter while driving)

For everything to look and work right in Viewpoint, turn on the rest of the list at the end of this guide too. These mods need to be on when the game starts; joining the server isn't enough. You only have to do this once.

Leave everything else off. The server turns on its other mods itself when you join, and extra ones make the game start slower. Keep these off in particular, because they cause problems: **Viewpoint - Roofs (WIP)** and anything from **Tomb's**.

**Already have a long list turned on?** Close the game, right-click `Shorten-Zomboid-Menu-Mods.ps1` (in the zip) and choose **Run with PowerShell**. It turns off what you don't need and keeps a backup of your old list. It doesn't turn anything on.

## 6. Restart and approve the Java mods

Close the game completely and start it again. **ZombieBuddy** asks whether to allow each Java mod. **Approve them all**, including Viewpoint Zombie Fix, Fence Lunge Crash Fix and Smooth Land Loading.

Whenever you change your main menu mods, restart the game completely before you join.

## 7. Check your setup

1. Close the game.
2. Right-click `Check-Zomboid-Server-Mods.ps1` (in the zip) and choose **Run with PowerShell**. If Windows asks whether to open or run it, say yes.
3. If it says **ALL GOOD**, you're ready. If it says **NOT READY**, follow the numbered list and run it again.

It only looks at your files and doesn't change anything. It checks our own mods, not the Workshop ones, so still make sure Steam has finished downloading.

## 8. Connect to the server

You need **Tailscale** installed and signed in with the invite you were sent. Then, in Zomboid:

1. **Join** → **Add server** (or **Edit** your existing entry).
2. Fill in:

   | Field | Value |
   |---|---|
   | IP | `100.71.115.52` |
   | Port | `16261` |
   | Server password | `n` |
   | Account username / password | Choose your own. Use the same ones every time. |

3. Save and connect.

**Expect the first join to be slow:** the game reloads every mod and then loads the map, which takes about 2–4 minutes. The server waits up to 5 minutes, so don't quit early.

## Settings worth changing in game

- **Viewpoint settings** (press **Delete**):
  - **UI → Inventory screen:** untick **Viewpoint UI** if the inventory shows your character glitching.
  - **Graphics:** **Motion blur** off, if you don't like it.
- **Stuttering while driving:** make sure **Smooth Land Loading** is on in the main menu, and turn off the Viewpoint minimap. **Options** → **Mods** (the last tab) → **Project Viewpoint Minimap** → untick the option that shows the map.
- **Still stuttering while driving:** in the Viewpoint settings (press **Delete**), open **World** → **Chunks** and raise **In multiplayer, a chunk waits at most (ms)** from 150 to **750**.
- **Martial arts:** press **K** to open the martial arts window. The key for "next style / none" switches the mod off when it lands on **None**. If punches stop working, check the style with **K**.

## If something goes wrong

- **Not sure what's wrong:** run the check from step 7 and send us a screenshot of the window.
- **Zombies have missing heads or skin:** make sure **Viewpoint Zombie Fix** is on in the main menu, then restart the game completely.
- **"Wrong password":** the server password is `n`. Your account password is a separate thing.
- **Can't join after a mod update:** let Steam finish its downloads, restart Steam, and try again.
- **Asked to pick a spawn when you already have a character:** **don't pick one.** Close the game and tell us first, so the character can be saved.
- **The game crashes or won't load:** send `C:\Users\<your name>\Zomboid\console.txt` **before** restarting the game. A restart overwrites it.
- **Don't share or upload** `ServerFixes`. It's only for our server.

## Full list of main menu mods

Turn these on in **Mods** (step 5). If one is missing, Steam is probably still downloading it.

- 3D Curtains & Blinds for Viewpoint [B42] byDGV
- 3D Helicopter Event - Project Viewpoint
- 3D Windows for Viewpoint [B42] byDGV
- 6336 3D models for Viewpoint [sour_kisel]
- Animated Vehicle Parts Fix
- [B42] Mod Manager
- DeadWorks Vehicle Framework
- Fence Lunge Crash Fix
- Filibuster Rhymes' Certified Used Cars!
- Fluffy Hair
- GarageWorks
- HydeCo. Beavers!
- HydeCo. Knox Underground!
- HydeCo. Knox Underground! Viewpoint Support
- Immersive Driving
- Immersive Snow
- Immersive Snow - Viewpoint
- Knox Inventory
- LiveWater
- LiveWater - Viewpoint 3D models
- LiveWire
- LiveWire - Viewpoint models
- Mod Load Order Sorter [b42]
- Pear-Shaped Female Body XL
- Pear-Shaped Female Body XL - Fingers
- Project Viewpoint - KI5 Vehicle Parts Fix
- Project Viewpoint Minimap (PZ3D Minimap) [B42]
- Project Viewpoint QOL
- Project Viewpoint: General Mod Map Fix
- Project Viewpoint: Recoil & ADS (Viewpoint add-on)
- Project Viewpoint: TREE in 3D
- Project Viewpoint: True Weathers & Lighting
- Project Viewpoint: True Weathers - Gameplay
- SEVNCE's Viewpoint Wristwatch
- Smooth Land Loading
- Snowbound Winter
- Snowbound Winter - True Starting Snow
- Spongie's Character Customisation
- Spongie's Character Customisation - Details Pack
- Spongie's Character Customisation - Details Pack HD Textures
- Spongie's Open Jackets [BASE]
- STFO 3T: Traps, Turrets and Towers
- The Only Cure+ (Field Surgery)
- Viewpoint
- Viewpoint - Advanced Throwables
- Viewpoint - Equipment Overlays
- Viewpoint - Interface
- Viewpoint - Right Click Fix
- Viewpoint Advanced Movement
- Viewpoint Advanced Movement (server part)
- Viewpoint Foraging
- Viewpoint True Ballistics
- Viewpoint Zombie Fix
- Viewpoint: Living Props
- ZombieBuddy

Optional: **Viewpoint - Classic Third-Person Camera**, **Project Viewpoint QOL Controller Support**. The server doesn't use these, so only add them if you want them.
