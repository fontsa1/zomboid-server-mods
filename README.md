# Joining the Zomboid server: mod setup

Do these once, in order. It takes a while the first time, mostly waiting for Steam to download the mods.

## 1. Subscribe to the mod collection

1. Open the collection on Steam: <https://steamcommunity.com/sharedfiles/filedetails/?id=3857555024>
2. Click **Subscribe to all**.
3. Open Steam's **Downloads** page and wait until every Project Zomboid download has finished. There are over 200 mods, so this can take a while.

If you were subscribed to **Viewpoint - Roofs (WIP)** or **Viewpoint - Physics & Collision**, unsubscribe from them. The server doesn't use them any more.

## 2. Install our own mods

Four of the server's mods aren't on the Workshop. They come in **Zomboid Server Mods.zip**.

1. Close Project Zomboid.
2. Unzip it and copy the four folders into `C:\Users\<your name>\Zomboid\mods\`
   (`IHateStuartLittleB42`, `PropaneAndSheets`, `RepairMoreClothing`, `ServerFixes`).
3. If you have an old `ViewpointMaskFix` folder there, delete it.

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

## 5. First start: approve the Java mods

Several mods (Viewpoint and its add-ons) run through **ZombieBuddy**. The first time you start the game, ZombieBuddy asks whether to allow each one. **Approve them all**; the server needs them.

## 6. Turn on the body mods

At the main menu, open **Mods** and make sure these are turned on:

- **Tomb's body** mods
- **Spongie's** mods

Turn everything else off in the main menu. The server loads the rest of its mods itself when you join, and extra mods switched on at the menu can cause errors.

## 7. Connect to the server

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
- **Martial arts:** press **K** to open the martial arts window. The key for "next style / none" switches the mod off when it lands on **None**. If punches stop working, check the style with **K**.

## If something goes wrong

- **"Wrong password":** the server password is `n`. Your account password is a separate thing.
- **Can't join after a mod update:** let Steam finish its downloads, restart Steam, and try again.
- **Asked to pick a spawn when you already have a character:** **don't pick one.** Close the game and tell us first, so the character can be saved.
- **The game crashes or won't load:** send `C:\Users\<your name>\Zomboid\console.txt` **before** restarting the game. A restart overwrites it.
- **Don't share or upload** `ServerFixes`. It's only for our server.
