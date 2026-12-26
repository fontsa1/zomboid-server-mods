# Check Zomboid Server Mods
# Checks that our server's own mods are installed correctly on this PC.
# It only looks: it never changes, downloads, deletes or sends anything.
#
# How to run: right-click this file and choose "Run with PowerShell".
# If your Zomboid folder is somewhere unusual:
#   .\Check-Zomboid-Server-Mods.ps1 -ZomboidFolder 'D:\Zomboid'
param(
    [string]$ZomboidFolder = (Join-Path $env:USERPROFILE 'Zomboid'),
    [switch]$NoPause
)
$ErrorActionPreference = 'Stop'
$Version = '2026-12-25'

# Folder, zip it comes in, needs to be on in the main menu, optional
$Mods = @(
    @{ Folder = 'IHateStuartLittleB42'; Zip = 'Zomboid Server Mods.zip'; Menu = $false; Optional = $false }
    @{ Folder = 'PropaneAndSheets';     Zip = 'Zomboid Server Mods.zip'; Menu = $false; Optional = $false }
    @{ Folder = 'RepairMoreClothing';   Zip = 'Zomboid Server Mods.zip'; Menu = $false; Optional = $false }
    @{ Folder = 'ServerFixes';          Zip = 'Zomboid Server Mods.zip'; Menu = $false; Optional = $false }
    @{ Folder = 'ViewpointZombieFix';   Zip = 'Zomboid Server Mods.zip'; Menu = $true;  Optional = $false }
    @{ Folder = 'FenceLungeCrashFix';   Zip = 'Zomboid Server Mods.zip'; Menu = $true;  Optional = $false }
    @{ Folder = 'SmoothLandLoading';    Zip = 'Zomboid Server Mods.zip'; Menu = $true;  Optional = $true }
)

# The correct files: fingerprint (start of SHA-256), then path inside the mods folder.
$Manifest = @'
00df699cd77a7cd3e34f17d10740ee4e ServerFixes/42/media/textures/Body/Masks/Chest.png
04d27bb4398bf784aa7a2a0e93a4d789 IHateStuartLittleB42/common/media/models_X/WorldItems/bowlRatSpaghettiMeatballsHand.fbx
0a389bee7b7131128ac3b43d2ba6421d IHateStuartLittleB42/common/media/textures/StuartSmoke.png
0ae6c39a1721d30d03187b65996d7e79 ServerFixes/42/media/textures/Clothes/Bathrobe/Masks/Head.png
0ae6c39a1721d30d03187b65996d7e79 ServerFixes/42/media/textures/Clothes/Vest/Masks/Head.png
0b41085c26ff7ff5c2f251ed2ef7e403 ServerFixes/42/media/textures/Clothes/SuitJacket/Masks/Head.png
0c41a67c8511c988c9324ad45f78c92f PropaneAndSheets/42/media/lua/shared/Translate/EN/Recipes.json
0ecccf58fae648fe8acfc403fa5a2150 IHateStuartLittleB42/common/media/models_X/WorldItems/bowlRatSpaghettiMeatballs_ground.fbx
10f1cb095fc7732ddfa1190c73c7fdfa ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/PeaCoatClosedMasks/Chest.png
10f75b8a8f21d8fe07891c0c74eda367 IHateStuartLittleB42/common/media/textures/item_StuartLittleCooked.png
12478680d6ad45a15c57f48a67b2f033 ServerFixes/42/media/textures/Clothes/JacketLong/Masks/Waist.png
1392205b25316bdd0b5afcc38284560c ServerFixes/42/media/textures/Clothes/Poncho/Masks/RightLeg.png
13cf85e6fb0fa5ef70f5acc770b88889 IHateStuartLittleB42/common/media/models_X/WorldItems/H_StuartSpaghetti.fbx
152c906bfdee9db036792835d33b28bf ServerFixes/42/media/textures/Clothes/Hat/Masks/Belt.png
152c906bfdee9db036792835d33b28bf ServerFixes/42/media/textures/Clothes/Hat/Masks/Chest.png
152c906bfdee9db036792835d33b28bf ServerFixes/42/media/textures/Clothes/Hat/Masks/Crotch.png
152c906bfdee9db036792835d33b28bf ServerFixes/42/media/textures/Clothes/Hat/Masks/Dress.png
152c906bfdee9db036792835d33b28bf ServerFixes/42/media/textures/Clothes/Hat/Masks/LeftArm.png
152c906bfdee9db036792835d33b28bf ServerFixes/42/media/textures/Clothes/Hat/Masks/LeftFoot.png
152c906bfdee9db036792835d33b28bf ServerFixes/42/media/textures/Clothes/Hat/Masks/LeftHand.png
152c906bfdee9db036792835d33b28bf ServerFixes/42/media/textures/Clothes/Hat/Masks/LeftLeg.png
152c906bfdee9db036792835d33b28bf ServerFixes/42/media/textures/Clothes/Hat/Masks/RightArm.png
152c906bfdee9db036792835d33b28bf ServerFixes/42/media/textures/Clothes/Hat/Masks/RightFoot.png
152c906bfdee9db036792835d33b28bf ServerFixes/42/media/textures/Clothes/Hat/Masks/RightHand.png
152c906bfdee9db036792835d33b28bf ServerFixes/42/media/textures/Clothes/Hat/Masks/RightLeg.png
152c906bfdee9db036792835d33b28bf ServerFixes/42/media/textures/Clothes/Hat/Masks/Waist.png
166a3cee6e2161da99a1a2440ee01592 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketOpenMasks/Chest.png
16cfaec654a56037a8ba420c19eefa0e IHateStuartLittleB42/42/media/scripts/SL_recipes.txt
171530c04815b6e24025716d520043bd ServerFixes/42/media/textures/Clothes/Poncho/Masks/Chest.png
173fb5c847b5add2b49ab60d521ae9e2 IHateStuartLittleB42/common/media/textures/WorldItems/NicotineStuartLittleBurnt.png
181a63459b2e35bb1795202adc787458 IHateStuartLittleB42/common/media/textures/item_StuartLittleSpaghettiIcon.png
18bec1824fa623dc8f99921310112cd1 ViewpointZombieFix/42/mod.info
18bec1824fa623dc8f99921310112cd1 ViewpointZombieFix/common/mod.info
196bb37ca38fab6ebebc45f4a78c6f41 ServerFixes/42/media/textures/Clothes/Jacket/Masks/Chest.png
1bc37cffe86a5da1a9b7d1850efa3d1f ServerFixes/42/media/textures/Clothes/Poncho/Masks/LeftLeg.png
1d71e6836a9dd4e0f796003ed1ee5eab ServerFixes/42/media/textures/Clothes/JacketLong/Masks/Chest.png
214658cb30c16c1b061b0748be2e5d0c ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketClosedMasks/LeftHand.png
214658cb30c16c1b061b0748be2e5d0c ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketOpenMasks/LeftHand.png
214658cb30c16c1b061b0748be2e5d0c ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightVestMasks/LeftHand.png
214658cb30c16c1b061b0748be2e5d0c ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/PeaCoatClosedMasks/LeftHand.png
214658cb30c16c1b061b0748be2e5d0c ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/ShortSleeve/ShortClosedMasks/LeftHand.png
24eb6ff9218eb8c884a2e03ba8fd401a IHateStuartLittleB42/common/media/textures/WorldItems/StuartLittleSlicedCooked.png
26ef677d6a069d0d37296740e5b23e54 ServerFixes/42/media/textures/Clothes/SuitJacket/Masks/LeftArm.png
279a7ff3593fb2380851d1cf2a67114e ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/PeaCoatClosedMasks/RightLeg.png
28f1c00b2f94dfd3229179b78c25de7c PropaneAndSheets/42/mod.info
293449b3aaf1de7f897ccfb619945b45 IHateStuartLittleB42/common/media/textures/item_StuartLittleSpaghettiCookedIcon.png
2996b2f80652fa859babffc66d583bc2 ServerFixes/42/media/textures/Clothes/Dress_Textures/JudgeRobeMask/Chest.png
29b47707e60b29557ce5106a30b0d50d IHateStuartLittleB42/common/media/textures/WorldItems/saucepanWithStuartLittleSpaghetti.png
2e1120e3b875462027d3234f97a97219 IHateStuartLittleB42/common/media/models_X/WorldItems/GroundStuartLittle.FBX
2e320da97282860aff28ae5d72db4967 ServerFixes/42/media/textures/Clothes/Vest/Masks/Chest.png
2e5e73df8a627a4e29c86ba91db5c7d9 ServerFixes/42/media/textures/Clothes/Dress_Textures/JudgeRobeMask/RightFoot.png
2eb3beef90afbdc30a09763001d175d7 IHateStuartLittleB42/common/media/textures/item_CrucifiedStuartLittle.png
325d11ad14a08ae39f8fdb2f58bb0d3f IHateStuartLittleB42/common/media/models_X/WorldItems/CrucifiedStuartLittle.fbx
32b6cf33b8380ad3be5fb39950935a1b IHateStuartLittleB42/common/media/models_X/WorldItems/RatMeatballs.fbx
32d144b12fe724d1072fc925791a25b9 IHateStuartLittleB42/common/media/textures/item_NicotineStuartLittleBurnt.png
33242046d17785f922ede7161e42bc73 IHateStuartLittleB42/common/media/textures/Item_RatMeatballsIcon.png
334a1e51cc7c63e5238aad75dfffa4e4 IHateStuartLittleB42/common/media/models_X/WorldItems/StuartLittleRotated.fbx
342e9377f4e55ce6febb9c9c1678468c ServerFixes/42/media/textures/Body/Masks/Belt.png
342e9377f4e55ce6febb9c9c1678468c ServerFixes/42/media/textures/Clothes/SuitJacket/Masks/Belt.png
353f289cb4eb56d564eba7f81c3b3933 ServerFixes/42/media/textures/Body/Masks/LeftHand.png
353f289cb4eb56d564eba7f81c3b3933 ServerFixes/42/media/textures/Clothes/Bathrobe/Masks/LeftHand.png
353f289cb4eb56d564eba7f81c3b3933 ServerFixes/42/media/textures/Clothes/Dress_Textures/JudgeRobeMask/LeftHand.png
353f289cb4eb56d564eba7f81c3b3933 ServerFixes/42/media/textures/Clothes/Hoodie/Masks/lefthand.png
353f289cb4eb56d564eba7f81c3b3933 ServerFixes/42/media/textures/Clothes/Jacket/Masks/LeftHand.png
353f289cb4eb56d564eba7f81c3b3933 ServerFixes/42/media/textures/Clothes/JacketLong/Masks/LeftHand.png
353f289cb4eb56d564eba7f81c3b3933 ServerFixes/42/media/textures/Clothes/JacketPadded/Masks/LeftHand.png
353f289cb4eb56d564eba7f81c3b3933 ServerFixes/42/media/textures/Clothes/Poncho/Masks/LeftHand.png
353f289cb4eb56d564eba7f81c3b3933 ServerFixes/42/media/textures/Clothes/Shirt_Tshirt_Textures/Bowling_Masks/LeftHand.png
353f289cb4eb56d564eba7f81c3b3933 ServerFixes/42/media/textures/Clothes/SuitJacket/Masks/LeftHand.png
353f289cb4eb56d564eba7f81c3b3933 ServerFixes/42/media/textures/Clothes/Vest/Masks/LeftHand.png
36bba9014781b859c6f9e9cd95555906 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketClosedMasks/Waist.png
36bba9014781b859c6f9e9cd95555906 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightVestMasks/Waist.png
36dc4a67445d4edee121039a78b5be8b ServerFixes/42/media/textures/Clothes/Poncho/Masks/Waist.png
389485b6618887231761abc400b31760 IHateStuartLittleB42/42/media/lua/shared/Translate/EN/Tooltip.json
390c068513c5361489839efa744e67b6 ServerFixes/42/media/textures/Clothes/Bathrobe/Masks/RightLeg.png
3972dc9744f6499f0f9b2dbf76696f2a ServerFixes/42/media/lua/client/SpearTraps/LICENSE-SpearTraps.txt
3b623b25f3b16b37d6a3a42ec871d17a ServerFixes/42/media/textures/Clothes/Dress_Textures/JudgeRobeMask/LeftFoot.png
3c652d3b19edff4f25cc144ab482f4b4 IHateStuartLittleB42/common/media/models_X/weapons/1Handed/ThrownStuart.fbx
3cd74543abb884d2875546fd00d2b745 ServerFixes/42/media/lua/client/zz_ServerFixes_BTR82ATow.lua
3eb1b616be61bd56728d61933a27c7fe ServerFixes/42/media/textures/Clothes/SuitJacket/Masks/Chest.png
3f5e12283d3557b92c8e950a9828b9a4 IHateStuartLittleB42/common/media/textures/WorldItems/StuartLittleBurnt.png
411be87c85b7f6c79a5d5e815a9b7d1e ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/PeaCoatClosedMasks/Waist.png
42dbe9fcc4e04b4d8d5875a44dd6f308 FenceLungeCrashFix/42/media/java/client/FenceLungeCrashFix.jar
431e2347d48a821c57965c0558c6fa0b ServerFixes/42/media/textures/Clothes/Shirt_Tshirt_Textures/Bowling_Masks/Crotch.png
433d9a60caefbec80b888f928bd85251 IHateStuartLittleB42/common/media/textures/WorldItems/CrucifiedStuartLittle.png
43562f37fe0518eb62014c9f1c9cd78f ServerFixes/42/media/textures/Clothes/Shirt_Tshirt_Textures/Bowling_Masks/RightArm.png
442084ddcab96d2f70d0e59479593150 ServerFixes/42/media/textures/Clothes/Shirt_Tshirt_Textures/Bowling_Masks/Belt.png
4d4d0c445edd8413dfd5f51e0c2bcd4d ServerFixes/42/media/textures/Clothes/Hoodie/Masks/rightarm.png
4d4d0c445edd8413dfd5f51e0c2bcd4d ServerFixes/42/media/textures/Clothes/Poncho/Masks/RightArm.png
4f99751f92bad62eb4ed43c8db2787cb ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketClosedMasks/RightLeg.png
4f99751f92bad62eb4ed43c8db2787cb ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketOpenMasks/RightLeg.png
4f99751f92bad62eb4ed43c8db2787cb ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightVestMasks/RightLeg.png
4f99751f92bad62eb4ed43c8db2787cb ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/ShortSleeve/ShortClosedMasks/RightLeg.png
52564be0b26ae6b901221892b8b161a6 ServerFixes/42/media/textures/Clothes/Bathrobe/Masks/Belt.png
52564be0b26ae6b901221892b8b161a6 ServerFixes/42/media/textures/Clothes/Jacket/Masks/Belt.png
52564be0b26ae6b901221892b8b161a6 ServerFixes/42/media/textures/Clothes/JacketLong/Masks/Belt.png
52564be0b26ae6b901221892b8b161a6 ServerFixes/42/media/textures/Clothes/JacketPadded/Masks/Belt.png
52564be0b26ae6b901221892b8b161a6 ServerFixes/42/media/textures/Clothes/Poncho/Masks/Belt.png
52564be0b26ae6b901221892b8b161a6 ServerFixes/42/media/textures/Clothes/Vest/Masks/Belt.png
528d96e23be2ea628dae2188c04e71d6 IHateStuartLittleB42/common/media/models_X/weapons/2handed/BaseballRat_ground.fbx
5528f8c8b36af71c9d2ce9a6e969c508 IHateStuartLittleB42/common/media/textures/WorldItems/StuartLittleSliced.png
552ec00c44a912bfebae9cc67674afa3 IHateStuartLittleB42/common/media/textures/item_StuartLittleBurnt.png
5639c860fe4d2f85ab2125cc62a397c7 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketClosedMasks/Belt.png
5639c860fe4d2f85ab2125cc62a397c7 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketOpenMasks/Belt.png
5639c860fe4d2f85ab2125cc62a397c7 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightVestMasks/Belt.png
5639c860fe4d2f85ab2125cc62a397c7 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/PeaCoatClosedMasks/Belt.png
5639c860fe4d2f85ab2125cc62a397c7 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/ShortSleeve/ShortClosedMasks/Belt.png
56624191251cb5684c671c3bb275868b IHateStuartLittleB42/42/media/lua/shared/Translate/EN/UI.json
57a25b63b821392f5446d599720b44fb IHateStuartLittleB42/common/media/models_X/weapons/2handed/StuartSpear.fbx
58056e446cc385e97e6719fa146bbf7e IHateStuartLittleB42/common/media/models_X/WorldItems/H_SaucepanPasta.fbx
58e46101b9732f347b1d09ef8f44c877 PropaneAndSheets/42/media/lua/shared/Translate/EN/IG_UI.json
5927f26f2ae52458aca80c907ef33685 ServerFixes/42/media/textures/Clothes/Bathrobe/Masks/Crotch.png
5927f26f2ae52458aca80c907ef33685 ServerFixes/42/media/textures/Clothes/Vest/Masks/Crotch.png
5a0d5551945478d1aff3431a7a82eaea IHateStuartLittleB42/common/media/textures/WorldItems/NewStuartNoBlood.png
5b606b551744981df8fa8fbdd77a62f9 IHateStuartLittleB42/42/media/lua/shared/Translate/EN/Recipes.json
5b6665b57c88c6b80262e50cbc312001 ServerFixes/42/media/textures/Clothes/Hoodie/Masks/leftarm.png
5b6665b57c88c6b80262e50cbc312001 ServerFixes/42/media/textures/Clothes/Poncho/Masks/LeftArm.png
5bbbb801aa9ca97fbf82a672ed2ccd09 IHateStuartLittleB42/common/media/textures/WorldItems/RatMeatBallTexture.png
5bd019a27b6aac71884b5838d1a10796 IHateStuartLittleB42/common/media/models_X/WorldItems/H_RatMeatballs.fbx
5dc6df06bccd9a6d92d43fb0d7cfb573 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/PeaCoatClosedMasks/Crotch.png
5f5fb60028e18b385e231db811a97152 IHateStuartLittleB42/common/media/textures/WorldItems/StuartLittleSlicedBurnt.png
6285ab1645ce249e6455618764a15c9c ServerFixes/42/media/textures/Clothes/Dress_Textures/JudgeRobeMask/RightLeg.png
635221dcd4fa50cefbb9f1a26c19baa4 IHateStuartLittleB42/common/media/textures/item_BaseballRat.png
65e3595d0f08cdcaf31b498173551193 IHateStuartLittleB42/common/media/textures/DeadRat.png
66ddf63125306449f2b024402ba79cb2 ServerFixes/42/media/textures/Clothes/Shirt_Tshirt_Textures/Bowling_Masks/Waist.png
682abf6e2705a7d73f63a5a17ebf0e70 ServerFixes/42/media/textures/Clothes/SuitJacket/Masks/Waist.png
6a4c71679d45a164564f1b8e7bcd9edb IHateStuartLittleB42/common/media/textures/IgniteStuart.png
722dace8347ec182513efb4c087ee253 ServerFixes/42/media/textures/Clothes/JacketPadded/Masks/Head.png
726a935edad95c34fa52af489a94b2a5 SmoothLandLoading/42/media/java/client/SmoothLandLoading.jar
763503940329594dbb790bf286fcb04f IHateStuartLittleB42/common/media/textures/IckySticks.png
7873343d7a2ab71b513f00aad7a80a39 IHateStuartLittleB42/common/media/textures/WorldItems/RatMeatBallCookedTexture.png
78e36915006f6471d7073a1984821750 ServerFixes/42/mod.info
796948f02e6891eab32b02bf3be38912 RepairMoreClothing/42/media/lua/shared/RepairMoreClothing.lua
79b8a18aaf7e9b357317f039873b6a1a ServerFixes/42/media/textures/Clothes/Hoodie/Masks/head.png
79babed5bcea14e1519bdf061d0e9f90 ServerFixes/42/media/textures/Clothes/Shirt_Tshirt_Textures/Bowling_Masks/Head.png
7d49c66887868e6ffb8fc7eb97abde14 ServerFixes/42/media/textures/Clothes/Hoodie/Masks/crotch.png
7d6bec3c3710b880ed0e20356ce67f6c ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketClosedMasks/LeftLeg.png
7d6bec3c3710b880ed0e20356ce67f6c ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketOpenMasks/LeftLeg.png
7d6bec3c3710b880ed0e20356ce67f6c ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightVestMasks/LeftLeg.png
7d6bec3c3710b880ed0e20356ce67f6c ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/ShortSleeve/ShortClosedMasks/LeftLeg.png
7e0482fc4c350e45d3a67600bbefcceb PropaneAndSheets/42/media/lua/shared/Translate/EN/ContextMenu.json
8131cc8b5150f4eab2523877d12fc086 ServerFixes/42/media/textures/Body/Masks/Head.png
8244b191716b530707dd458f2ef4e2a1 ServerFixes/42/media/textures/Clothes/Dress_Textures/JudgeRobeMask/Head.png
83c1b9c99b14a5537b8c07f47a721dab ServerFixes/42/media/textures/Clothes/JacketLong/Masks/Head.png
83cf73f0aedc2e0270ef7e597d47077c PropaneAndSheets/42/media/scripts/PAS_recipes.txt
85a7824a82b768fa17e686ce5ba4e3bf ServerFixes/42/media/textures/Body/Masks/RightArm.png
85a7824a82b768fa17e686ce5ba4e3bf ServerFixes/42/media/textures/Clothes/Bathrobe/Masks/RightArm.png
85a7824a82b768fa17e686ce5ba4e3bf ServerFixes/42/media/textures/Clothes/Dress_Textures/JudgeRobeMask/RightArm.png
85a7824a82b768fa17e686ce5ba4e3bf ServerFixes/42/media/textures/Clothes/Jacket/Masks/RightArm.png
85a7824a82b768fa17e686ce5ba4e3bf ServerFixes/42/media/textures/Clothes/JacketLong/Masks/RightArm.png
85a7824a82b768fa17e686ce5ba4e3bf ServerFixes/42/media/textures/Clothes/JacketPadded/Masks/RightArm.png
85a7824a82b768fa17e686ce5ba4e3bf ServerFixes/42/media/textures/Clothes/Vest/Masks/RightArm.png
8659f8a3d6069998e9e99d8c425cc4c5 ServerFixes/42/media/textures/Clothes/Jacket/Masks/Head.png
8701680d4158c1251cf279402ef62500 FenceLungeCrashFix/42/mod.info
8701680d4158c1251cf279402ef62500 FenceLungeCrashFix/common/mod.info
891a2e6b1eb22898f702082a17cf6e58 IHateStuartLittleB42/42/media/AnimSets/placeholder.txt
891a2e6b1eb22898f702082a17cf6e58 IHateStuartLittleB42/42/media/actiongroups/placeholder.txt
891a2e6b1eb22898f702082a17cf6e58 IHateStuartLittleB42/common/media/AnimSets/placeholder.txt
891a2e6b1eb22898f702082a17cf6e58 IHateStuartLittleB42/common/media/actiongroups/placeholder.txt
891a2e6b1eb22898f702082a17cf6e58 PropaneAndSheets/42/media/AnimSets/placeholder.txt
891a2e6b1eb22898f702082a17cf6e58 PropaneAndSheets/42/media/actiongroups/placeholder.txt
891a2e6b1eb22898f702082a17cf6e58 PropaneAndSheets/common/media/AnimSets/placeholder.txt
891a2e6b1eb22898f702082a17cf6e58 PropaneAndSheets/common/media/actiongroups/placeholder.txt
891a2e6b1eb22898f702082a17cf6e58 RepairMoreClothing/42/media/AnimSets/placeholder.txt
891a2e6b1eb22898f702082a17cf6e58 RepairMoreClothing/42/media/actiongroups/placeholder.txt
891a2e6b1eb22898f702082a17cf6e58 RepairMoreClothing/common/media/AnimSets/placeholder.txt
891a2e6b1eb22898f702082a17cf6e58 RepairMoreClothing/common/media/actiongroups/placeholder.txt
891a2e6b1eb22898f702082a17cf6e58 ServerFixes/42/media/AnimSets/placeholder.txt
891a2e6b1eb22898f702082a17cf6e58 ServerFixes/42/media/actiongroups/placeholder.txt
891a2e6b1eb22898f702082a17cf6e58 ServerFixes/common/media/AnimSets/placeholder.txt
891a2e6b1eb22898f702082a17cf6e58 ServerFixes/common/media/actiongroups/placeholder.txt
89898a9d85bdb7a072b8e2fc79b832c3 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketClosedMasks/Dress.png
89898a9d85bdb7a072b8e2fc79b832c3 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketOpenMasks/Dress.png
89898a9d85bdb7a072b8e2fc79b832c3 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightVestMasks/Dress.png
89898a9d85bdb7a072b8e2fc79b832c3 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/PeaCoatClosedMasks/Dress.png
89898a9d85bdb7a072b8e2fc79b832c3 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/ShortSleeve/ShortClosedMasks/Dress.png
8a2572eb18d95aeb8c85e18474c5c110 ServerFixes/42/media/textures/Clothes/Shirt_Tshirt_Textures/Bowling_Masks/LeftArm.png
8ac0ee34d95361dc2614c0f0c9159eb0 IHateStuartLittleB42/42/media/lua/server/StuartLittleB42_Recipes.lua
8b009d3d5bff89dc6bbc439d700a31a9 ServerFixes/42/media/textures/Clothes/JacketPadded/Masks/Waist.png
8d30691334d8f2430e12e7d2771509e2 ServerFixes/42/media/textures/Clothes/SuitJacket/Masks/RightArm.png
8db5d0125e85dcce96f78cb3152a39de ServerFixes/42/media/textures/Clothes/Poncho/Masks/Head.png
9058ee2daf4126ba210d76ba2d623341 IHateStuartLittleB42/common/media/textures/LobotomizeStuart.png
918bdf9339bdcc281031471162f8ad93 IHateStuartLittleB42/common/media/textures/item_StuartLittleSliced.png
922c365dd58f78ebc2df30e38431f5f9 ServerFixes/42/media/textures/Clothes/Hat/Masks/Head.png
9358587acb0653ca5f1aa8f7860bc033 IHateStuartLittleB42/common/media/textures/Item_RatMeatballsCookedIcon.png
94ba06bd10fc3ba4245a04f6f3da94f9 ServerFixes/42/media/textures/Clothes/Shirt_Tshirt_Textures/Bowling_Masks/Chest.png
968fce5ee9857a5511448a5595bb9944 ServerFixes/42/media/textures/Body/Masks/Crotch.png
968fce5ee9857a5511448a5595bb9944 ServerFixes/42/media/textures/Clothes/Dress_Textures/JudgeRobeMask/Crotch.png
968fce5ee9857a5511448a5595bb9944 ServerFixes/42/media/textures/Clothes/Jacket/Masks/Crotch.png
968fce5ee9857a5511448a5595bb9944 ServerFixes/42/media/textures/Clothes/JacketPadded/Masks/Crotch.png
968fce5ee9857a5511448a5595bb9944 ServerFixes/42/media/textures/Clothes/SuitJacket/Masks/Crotch.png
968fce5ee9857a5511448a5595bb9944 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketClosedMasks/Crotch.png
968fce5ee9857a5511448a5595bb9944 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketOpenMasks/Crotch.png
968fce5ee9857a5511448a5595bb9944 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightVestMasks/Crotch.png
968fce5ee9857a5511448a5595bb9944 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/ShortSleeve/ShortClosedMasks/Crotch.png
998f1b33a35352c1a9bbbd1d9b9160bc IHateStuartLittleB42/common/media/models_X/weapons/2handed/BaseballRat.fbx
9a655b089e4bb56190f97f481807de37 SmoothLandLoading/42/mod.info
9a655b089e4bb56190f97f481807de37 SmoothLandLoading/common/mod.info
9bc65ea564d01d72cfd40262251ab0a0 ServerFixes/42/media/textures/Clothes/Bathrobe/Masks/Waist.png
9bc65ea564d01d72cfd40262251ab0a0 ServerFixes/42/media/textures/Clothes/Hoodie/Masks/waist.png
9bc65ea564d01d72cfd40262251ab0a0 ServerFixes/42/media/textures/Clothes/Vest/Masks/Waist.png
9fb4561cf8089eb8777ed5506f76fde7 ServerFixes/42/media/textures/Clothes/Hoodie/Masks/chest.png
9fc7039f6b46aad0e7bbb075e0921674 ServerFixes/42/media/textures/Clothes/JacketPadded/Masks/Chest.png
9fe61ceee558c4d5a3e6ebe447fc5988 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketClosedMasks/RightFoot.png
9fe61ceee558c4d5a3e6ebe447fc5988 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketOpenMasks/RightFoot.png
9fe61ceee558c4d5a3e6ebe447fc5988 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightVestMasks/RightFoot.png
9fe61ceee558c4d5a3e6ebe447fc5988 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/PeaCoatClosedMasks/RightFoot.png
9fe61ceee558c4d5a3e6ebe447fc5988 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/ShortSleeve/ShortClosedMasks/RightFoot.png
a04802c0dbfcf47dd6a572ef11bc9e00 ServerFixes/42/media/lua/client/SpearTraps/SpearTraps_ContextMenu.lua
a04af0bfd6fae5b2820d0666b9d77c7f IHateStuartLittleB42/42/media/lua/client/StuartLittleB42_Belittle.lua
a17d4fe9dfe34f1943e0aafa8de55fab IHateStuartLittleB42/common/media/textures/item_StuartLittle.png
a1ad9f3e29b5394d40c85fbb100e676d IHateStuartLittleB42/common/media/textures/item_StuartLittleSlicedBurnt.png
a2d457f0c424e1b5304a90d0d2894b5e IHateStuartLittleB42/common/media/sound/ratscream.ogg
a4b27fa4e202cf8dc92e4b15fd9e8610 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketClosedMasks/LeftFoot.png
a4b27fa4e202cf8dc92e4b15fd9e8610 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketOpenMasks/LeftFoot.png
a4b27fa4e202cf8dc92e4b15fd9e8610 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightVestMasks/LeftFoot.png
a4b27fa4e202cf8dc92e4b15fd9e8610 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/PeaCoatClosedMasks/LeftFoot.png
a4b27fa4e202cf8dc92e4b15fd9e8610 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/ShortSleeve/ShortClosedMasks/LeftFoot.png
a5647bb4ac55557cc7feeac77a9c3ffb IHateStuartLittleB42/common/media/textures/item_StuartBloody.png
a5960c4c2f28291a1622f00382914592 IHateStuartLittleB42/common/media/models_X/WorldItems/H_SaucepanPasta_SLS.fbx
a5a44225f7efdfe9466258c874839b6f IHateStuartLittleB42/common/media/textures/item_StuartSpear.png
a62a51a698e84224a820fcdf18fe5f97 IHateStuartLittleB42/common/media/models_X/WorldItems/StuartSpear.fbx
a7e87d76ffdcc5b17dcc26abe8599a88 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketClosedMasks/Chest.png
a7e87d76ffdcc5b17dcc26abe8599a88 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightVestMasks/Chest.png
a7e87d76ffdcc5b17dcc26abe8599a88 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/ShortSleeve/ShortClosedMasks/Chest.png
a965dc61c3ec4c5a3534e9f3bec4f482 ServerFixes/42/media/textures/Clothes/Bathrobe/Masks/LeftLeg.png
aac909b9a5b1f8cbf0afd708ddd47236 IHateStuartLittleB42/common/media/textures/item_NicotineStuartLittle.png
aacdc9f1420d0daadbc5e825ab9206cb ServerFixes/42/media/textures/Body/Masks/LeftLeg.png
aacdc9f1420d0daadbc5e825ab9206cb ServerFixes/42/media/textures/Clothes/Hoodie/Masks/leftleg.png
aacdc9f1420d0daadbc5e825ab9206cb ServerFixes/42/media/textures/Clothes/Jacket/Masks/LeftLeg.png
aacdc9f1420d0daadbc5e825ab9206cb ServerFixes/42/media/textures/Clothes/JacketPadded/Masks/LeftLeg.png
aacdc9f1420d0daadbc5e825ab9206cb ServerFixes/42/media/textures/Clothes/Shirt_Tshirt_Textures/Bowling_Masks/LeftLeg.png
aacdc9f1420d0daadbc5e825ab9206cb ServerFixes/42/media/textures/Clothes/SuitJacket/Masks/LeftLeg.png
ad83e6880fbc950dc84cea7367b9fa45 IHateStuartLittleB42/common/media/models_X/WorldItems/StuartLittle.fbx
b3a76102a7abc8c56b839aaa07b59f63 IHateStuartLittleB42/common/media/textures/WorldItems/LobotomizedStuartLittle.png
b48bfa7a0debeeeccf983dcaa79f737b ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/PeaCoatClosedMasks/LeftLeg.png
b72aba027b9d9fabcb1cb6f9ea72563f IHateStuartLittleB42/common/media/models_X/WorldItems/ground_meatballs2.fbx
b86090a41f2585a794b37de806e04b24 IHateStuartLittleB42/common/media/textures/item_LobotomizedStuartLittle.png
b909fa7e825a5917664e1436ab57e279 IHateStuartLittleB42/common/media/textures/WorldItems/StuartSpear.png
b909fa7e825a5917664e1436ab57e279 IHateStuartLittleB42/common/media/textures/WorldItems/ThrownStuart.png
b9d31d1de0eb7733248d7d9da973445c IHateStuartLittleB42/common/media/textures/Item_SaucepanwithStuartLittleSpaghettiIcon.png
b9f7d58bde679c23c36a6c4d66510b2c ServerFixes/42/media/textures/Clothes/Jacket/Masks/Waist.png
bbe2c9b6ca1ce3e84c46ff86c249c187 ServerFixes/42/media/textures/Clothes/Dress_Textures/JudgeRobeMask/Dress.png
bf1a41731a75c41a0e041e5d364c9f0c ServerFixes/42/media/textures/Body/Masks/Dress.png
bf1a41731a75c41a0e041e5d364c9f0c ServerFixes/42/media/textures/Clothes/Bathrobe/Masks/Dress.png
bf1a41731a75c41a0e041e5d364c9f0c ServerFixes/42/media/textures/Clothes/Hoodie/Masks/dress.png
bf1a41731a75c41a0e041e5d364c9f0c ServerFixes/42/media/textures/Clothes/Jacket/Masks/Dress.png
bf1a41731a75c41a0e041e5d364c9f0c ServerFixes/42/media/textures/Clothes/JacketLong/Masks/Dress.png
bf1a41731a75c41a0e041e5d364c9f0c ServerFixes/42/media/textures/Clothes/JacketPadded/Masks/Dress.png
bf1a41731a75c41a0e041e5d364c9f0c ServerFixes/42/media/textures/Clothes/Poncho/Masks/Dress.png
bf1a41731a75c41a0e041e5d364c9f0c ServerFixes/42/media/textures/Clothes/Shirt_Tshirt_Textures/Bowling_Masks/Dress.png
bf1a41731a75c41a0e041e5d364c9f0c ServerFixes/42/media/textures/Clothes/SuitJacket/Masks/Dress.png
bf1a41731a75c41a0e041e5d364c9f0c ServerFixes/42/media/textures/Clothes/Vest/Masks/Dress.png
c067e0ad5e57b7aee239e6ef3ac1777f ServerFixes/42/media/textures/Clothes/Vest/Masks/LeftLeg.png
c06b5a42dbc431eccbf9f75d72606f8f PropaneAndSheets/42/media/lua/shared/TimedActions/PAS_ISTakePropane.lua
c20a28502220d57661226c3fb68d4a23 ViewpointZombieFix/42/media/java/client/ViewpointZombieFix.jar
c2b89b519f271309212626402b13af2c IHateStuartLittleB42/common/media/textures/WorldItems/StuartLittleSpaghetti.png
c765c489de83b17c661455167ba24820 IHateStuartLittleB42/common/media/models_X/WorldItems/ground_meatballs.fbx
c834fb4e6306ddba1eff9927374c43ef IHateStuartLittleB42/42/poster.png
c834fb4e6306ddba1eff9927374c43ef IHateStuartLittleB42/common/poster.png
c855ecc2429577fecc42215edd809e4d IHateStuartLittleB42/common/media/textures/item_NicotineStuartLittleCooked.png
ca9ed4970220219dfa53f0c9f4ec01e4 IHateStuartLittleB42/common/media/textures/WorldItems/LobotomizedStuartLittleCooked.png
caa19685a70734c3da0a9aaa8f836b65 ServerFixes/42/media/textures/Clothes/Bathrobe/Masks/Chest.png
cb446bfeb0e5a73077b1fb93bf026a74 ServerFixes/42/media/textures/Body/Masks/LeftFoot.png
cb446bfeb0e5a73077b1fb93bf026a74 ServerFixes/42/media/textures/Clothes/Bathrobe/Masks/LeftFoot.png
cb446bfeb0e5a73077b1fb93bf026a74 ServerFixes/42/media/textures/Clothes/Hoodie/Masks/leftfoot.png
cb446bfeb0e5a73077b1fb93bf026a74 ServerFixes/42/media/textures/Clothes/Jacket/Masks/LeftFoot.png
cb446bfeb0e5a73077b1fb93bf026a74 ServerFixes/42/media/textures/Clothes/JacketLong/Masks/LeftFoot.png
cb446bfeb0e5a73077b1fb93bf026a74 ServerFixes/42/media/textures/Clothes/JacketPadded/Masks/LeftFoot.png
cb446bfeb0e5a73077b1fb93bf026a74 ServerFixes/42/media/textures/Clothes/Poncho/Masks/LeftFoot.png
cb446bfeb0e5a73077b1fb93bf026a74 ServerFixes/42/media/textures/Clothes/Shirt_Tshirt_Textures/Bowling_Masks/LeftFoot.png
cb446bfeb0e5a73077b1fb93bf026a74 ServerFixes/42/media/textures/Clothes/SuitJacket/Masks/LeftFoot.png
cb446bfeb0e5a73077b1fb93bf026a74 ServerFixes/42/media/textures/Clothes/Vest/Masks/LeftFoot.png
cc083fdfdb69a19db7595beb800764be IHateStuartLittleB42/42/media/scripts/SL_models.txt
cc744d76ba0e66af173e0e8f1e2d00d4 ServerFixes/42/media/textures/Body/Masks/Waist.png
cc744d76ba0e66af173e0e8f1e2d00d4 ServerFixes/42/media/textures/Clothes/Dress_Textures/JudgeRobeMask/Waist.png
cd18face5ebf0582b500f0791fada6b9 IHateStuartLittleB42/42/media/scripts/SL_items.txt
cf0b3094206783ab35f8a0ab573df7a4 IHateStuartLittleB42/common/media/textures/WorldItems/NicotineStuartLittle.png
d02c8d9250df8d47023dfd3cff375f61 ServerFixes/42/media/textures/Clothes/Vest/Masks/RightLeg.png
d1b2f6ff1c5aaea00b0582be9c19b8f7 IHateStuartLittleB42/common/media/textures/WorldItems/StuartLittleCooked.png
d1cf7a184b9b44950dd8020baeadc455 ServerFixes/42/media/textures/Clothes/Poncho/Masks/Crotch.png
d27e78e6e844ada4458e001c0f2a0dfa ServerFixes/42/media/textures/Clothes/Dress_Textures/JudgeRobeMask/LeftLeg.png
d30b1d20402f72d8e456678ccd3b0737 ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketOpenMasks/Waist.png
d37e139d0477551cc4ad12705980b969 IHateStuartLittleB42/42/media/lua/server/Items/StuartLittleB42_Distributions.lua
d4b66d50384bf9ddaa26db4b04263cf1 ServerFixes/42/media/textures/Clothes/Hoodie/Masks/rightleg.png
d4b66d50384bf9ddaa26db4b04263cf1 ServerFixes/42/media/textures/Clothes/Jacket/Masks/RightLeg.png
d4b66d50384bf9ddaa26db4b04263cf1 ServerFixes/42/media/textures/Clothes/JacketPadded/Masks/RightLeg.png
d4b66d50384bf9ddaa26db4b04263cf1 ServerFixes/42/media/textures/Clothes/Shirt_Tshirt_Textures/Bowling_Masks/RightLeg.png
d4b66d50384bf9ddaa26db4b04263cf1 ServerFixes/42/media/textures/Clothes/SuitJacket/Masks/RightLeg.png
d4f693b802b0440ad75c907be9c11a9c ServerFixes/42/media/textures/Clothes/JacketLong/Masks/RightLeg.png
d601d8fc9f55420e8e3dad3942b89f6d IHateStuartLittleB42/42/media/lua/shared/Translate/EN/ItemName.json
dcb6fec8349e4db4c9f300a4d21e2870 ServerFixes/42/media/textures/Body/Masks/RightLeg.png
dcfb861a8b966b5f59bb8f0ec6aef2da IHateStuartLittleB42/42/mod.info
e0ad5891ac6a1e31a5d671e0ed330e54 IHateStuartLittleB42/common/media/textures/item_LobotomizedStuartLittleBurnt.png
e32cc7ba0935cae97b7959a571be5911 IHateStuartLittleB42/common/media/textures/waterboardStuartLittle.png
e553f2081a49a302162c31f1d76903dd ServerFixes/42/media/textures/Clothes/Hoodie/Masks/belt.png
e6c7afcaa753e3918f67124fa8cdeab0 IHateStuartLittleB42/common/media/textures/WorldItems/NewStuartBloody.png
e71203b16cff44719510ed69bb6f7f07 IHateStuartLittleB42/common/media/textures/Item_SaucepanwithUncookedStuartLittleSpaghettiIcon.png
e7d462c0c84424995238d4766d761543 ServerFixes/42/media/textures/Clothes/JacketLong/Masks/LeftLeg.png
eb5257a41c5392346ab783d8ec67f9c1 ServerFixes/42/media/textures/Body/Masks/RightHand.png
eb5257a41c5392346ab783d8ec67f9c1 ServerFixes/42/media/textures/Clothes/Bathrobe/Masks/RightHand.png
eb5257a41c5392346ab783d8ec67f9c1 ServerFixes/42/media/textures/Clothes/Dress_Textures/JudgeRobeMask/RightHand.png
eb5257a41c5392346ab783d8ec67f9c1 ServerFixes/42/media/textures/Clothes/Hoodie/Masks/righthand.png
eb5257a41c5392346ab783d8ec67f9c1 ServerFixes/42/media/textures/Clothes/Jacket/Masks/RightHand.png
eb5257a41c5392346ab783d8ec67f9c1 ServerFixes/42/media/textures/Clothes/JacketLong/Masks/RightHand.png
eb5257a41c5392346ab783d8ec67f9c1 ServerFixes/42/media/textures/Clothes/JacketPadded/Masks/RightHand.png
eb5257a41c5392346ab783d8ec67f9c1 ServerFixes/42/media/textures/Clothes/Poncho/Masks/RightHand.png
eb5257a41c5392346ab783d8ec67f9c1 ServerFixes/42/media/textures/Clothes/Shirt_Tshirt_Textures/Bowling_Masks/RightHand.png
eb5257a41c5392346ab783d8ec67f9c1 ServerFixes/42/media/textures/Clothes/SuitJacket/Masks/RightHand.png
eb5257a41c5392346ab783d8ec67f9c1 ServerFixes/42/media/textures/Clothes/Vest/Masks/RightHand.png
eb67bcef415ba43ff364c20330abec8a ServerFixes/42/media/textures/Body/Masks/Mask.png
eb67bcef415ba43ff364c20330abec8a ServerFixes/42/media/textures/Clothes/Bathrobe/Masks/Mask.png
eb67bcef415ba43ff364c20330abec8a ServerFixes/42/media/textures/Clothes/Jacket/Masks/Mask.png
eb67bcef415ba43ff364c20330abec8a ServerFixes/42/media/textures/Clothes/JacketLong/Masks/Mask.png
eb67bcef415ba43ff364c20330abec8a ServerFixes/42/media/textures/Clothes/JacketPadded/Masks/Mask.png
eb67bcef415ba43ff364c20330abec8a ServerFixes/42/media/textures/Clothes/Poncho/Masks/Mask.png
eb67bcef415ba43ff364c20330abec8a ServerFixes/42/media/textures/Clothes/Shirt_Tshirt_Textures/Bowling_Masks/Mask.png
eb67bcef415ba43ff364c20330abec8a ServerFixes/42/media/textures/Clothes/SuitJacket/Masks/Mask.png
eb67bcef415ba43ff364c20330abec8a ServerFixes/42/media/textures/Clothes/Vest/Masks/Mask.png
eb67bcef415ba43ff364c20330abec8a ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketClosedMasks/Mask.png
eb67bcef415ba43ff364c20330abec8a ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketOpenMasks/Mask.png
eb67bcef415ba43ff364c20330abec8a ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightVestMasks/Mask.png
eb67bcef415ba43ff364c20330abec8a ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/PeaCoatClosedMasks/Mask.png
eb67bcef415ba43ff364c20330abec8a ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/ShortSleeve/ShortClosedMasks/Mask.png
ec7cbc9e16b160b9cbd0337e84d728e8 PropaneAndSheets/42/media/lua/client/PAS_PropaneMenu.lua
ed280a8910d2f8c040f7e7a471232f8d ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketClosedMasks/RightHand.png
ed280a8910d2f8c040f7e7a471232f8d ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightJacketOpenMasks/RightHand.png
ed280a8910d2f8c040f7e7a471232f8d ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/FlightVestMasks/RightHand.png
ed280a8910d2f8c040f7e7a471232f8d ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/LongSleeves/PeaCoatClosedMasks/RightHand.png
ed280a8910d2f8c040f7e7a471232f8d ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/ShortSleeve/ShortClosedMasks/RightHand.png
efe76c8d9d51e3ea0f605d2fe4eac9c2 IHateStuartLittleB42/common/media/textures/WorldItems/BaseballRat.png
f091e67a0bad23a7521d01d10e903987 IHateStuartLittleB42/common/media/textures/WorldItems/GroundStuartLittleTexture.png
f23d5225bdefe2c747b1fc5bcdb8104b RepairMoreClothing/42/mod.info
f2e72bc98a572a980b15aece07c3b7e5 IHateStuartLittleB42/common/media/models_X/WorldItems/CrucifiedStuartLittle_rotated.fbx
f3d123ae7baedf2995267d9fb1dc7c9d IHateStuartLittleB42/common/media/textures/WorldItems/NicotineStuartLittleCooked.png
f4034b60a82d9ed5ffebe603b527bb14 IHateStuartLittleB42/common/media/models_X/WorldItems/SaucepanPasta_SLS.fbx
f43680d52d28747947909b0508f2b32e ServerFixes/42/media/textures/Clothes/JacketLong/Masks/Crotch.png
f55ab3c8e9995de9def245e4d14b8fa1 ServerFixes/42/media/textures/Body/Masks/LeftArm.png
f55ab3c8e9995de9def245e4d14b8fa1 ServerFixes/42/media/textures/Clothes/Bathrobe/Masks/LeftArm.png
f55ab3c8e9995de9def245e4d14b8fa1 ServerFixes/42/media/textures/Clothes/Dress_Textures/JudgeRobeMask/LeftArm.png
f55ab3c8e9995de9def245e4d14b8fa1 ServerFixes/42/media/textures/Clothes/Jacket/Masks/LeftArm.png
f55ab3c8e9995de9def245e4d14b8fa1 ServerFixes/42/media/textures/Clothes/JacketLong/Masks/LeftArm.png
f55ab3c8e9995de9def245e4d14b8fa1 ServerFixes/42/media/textures/Clothes/JacketPadded/Masks/LeftArm.png
f55ab3c8e9995de9def245e4d14b8fa1 ServerFixes/42/media/textures/Clothes/Vest/Masks/LeftArm.png
f7767e51c8d38d067181632bba447cb6 ServerFixes/42/media/textures/Body/Masks/RightFoot.png
f7767e51c8d38d067181632bba447cb6 ServerFixes/42/media/textures/Clothes/Bathrobe/Masks/RightFoot.png
f7767e51c8d38d067181632bba447cb6 ServerFixes/42/media/textures/Clothes/Hoodie/Masks/rightfoot.png
f7767e51c8d38d067181632bba447cb6 ServerFixes/42/media/textures/Clothes/Jacket/Masks/RightFoot.png
f7767e51c8d38d067181632bba447cb6 ServerFixes/42/media/textures/Clothes/JacketLong/Masks/RightFoot.png
f7767e51c8d38d067181632bba447cb6 ServerFixes/42/media/textures/Clothes/JacketPadded/Masks/RightFoot.png
f7767e51c8d38d067181632bba447cb6 ServerFixes/42/media/textures/Clothes/Poncho/Masks/RightFoot.png
f7767e51c8d38d067181632bba447cb6 ServerFixes/42/media/textures/Clothes/Shirt_Tshirt_Textures/Bowling_Masks/RightFoot.png
f7767e51c8d38d067181632bba447cb6 ServerFixes/42/media/textures/Clothes/SuitJacket/Masks/RightFoot.png
f7767e51c8d38d067181632bba447cb6 ServerFixes/42/media/textures/Clothes/Vest/Masks/RightFoot.png
f854f1d9c3e247fb980120407078ff1f IHateStuartLittleB42/common/media/textures/item_LobotomizedStuartLittleCooked.png
faf9733ef9e200874c08124fd9ad1d36 IHateStuartLittleB42/common/media/textures/item_StuartLittleSlicedCooked.png
fc5a88438a567f4e2f21bf238b07c6b1 ServerFixes/42/media/textures/Clothes/Dress_Textures/JudgeRobeMask/Belt.png
fe0908827dea28f6f7d312ac279b774a IHateStuartLittleB42/common/media/textures/WorldItems/LobotomizedStuartLittleBurnt.png
fe22859d045cffd873845b1ff2c2fc0e ServerFixes/common/media/textures/clothes/Spongie/Jacket/Masks/ShortSleeve/ShortClosedMasks/Waist.png
ff466cc7b3a3eea9cf5de407a512ec97 IHateStuartLittleB42/common/media/textures/Item_GroundStuartLittleIcon.png
'@

$script:Fixes = New-Object System.Collections.Generic.List[string]
$script:Warnings = 0
function Say-Ok([string]$t)   { Write-Host '  [ OK ] ' -ForegroundColor Green -NoNewline; Write-Host $t }
function Say-Info([string]$t) { Write-Host '  [info] ' -ForegroundColor DarkGray -NoNewline; Write-Host $t }
function Say-Warn([string]$t) { $script:Warnings++; Write-Host '  [WARN] ' -ForegroundColor Yellow -NoNewline; Write-Host $t }
function Say-Bad([string]$t, [string]$fix) {
    Write-Host '  [ BAD] ' -ForegroundColor Red -NoNewline; Write-Host $t
    if (-not $script:Fixes.Contains($fix)) { $script:Fixes.Add($fix) }
}
function Close-Script([int]$code) {
    if (-not $NoPause) { Write-Host ''; Read-Host 'Press Enter to close' | Out-Null }
    exit $code
}
$sha = [System.Security.Cryptography.SHA256]::Create()
function Get-Print([string]$path) {
    $s = New-Object System.IO.FileStream($path, 'Open', 'Read', 'ReadWrite')
    try { return ([BitConverter]::ToString($sha.ComputeHash($s)) -replace '-', '').ToLower() } finally { $s.Dispose() }
}
function Read-Shared([string]$path) {
    $s = New-Object System.IO.FileStream($path, 'Open', 'Read', 'ReadWrite')
    $r = New-Object System.IO.StreamReader($s)
    try { return $r.ReadToEnd() } finally { $r.Dispose() }
}

try {
    Write-Host "Check Zomboid Server Mods (version $Version)" -ForegroundColor Cyan
    $modsFolder = Join-Path $ZomboidFolder 'mods'
    Write-Host "Looking in: $modsFolder"
    if (-not (Test-Path -LiteralPath $ZomboidFolder)) {
        Write-Host ''
        Write-Host "There is no Zomboid folder at $ZomboidFolder." -ForegroundColor Red
        Write-Host 'Start Project Zomboid once so it makes the folder, close it, then install the mods and run this again.'
        Close-Script 1
    }

    $expected = @{}
    foreach ($line in ($Manifest -split "`r?`n")) {
        if ($line -match '^([0-9a-f]+) (([^/]+)/.+)$') {
            if (-not $expected.ContainsKey($Matches[3])) { $expected[$Matches[3]] = @{} }
            $expected[$Matches[3]][$Matches[2]] = $Matches[1]
        }
    }

    # The main menu mod list
    $menu = $null
    $list = Join-Path $modsFolder 'default.txt'
    if (Test-Path -LiteralPath $list) {
        $menu = @()
        foreach ($line in ((Read-Shared $list) -split "`r?`n")) {
            if ($line -match '^\s*mod\s*=\s*(.+?),?\s*$') { $menu += $Matches[1].Trim().TrimStart('\') }
        }
    }

    Write-Host ''
    Write-Host '1. Our own mods' -ForegroundColor Cyan
    $good = @()
    foreach ($m in $Mods) {
        $name = $m.Folder
        $dir = Join-Path $modsFolder $name
        $reinstall = "Close the game, delete the folder '$dir' if it exists, then unzip $($m.Zip) so that '$name' sits directly inside '$modsFolder'."
        if (-not (Test-Path -LiteralPath $dir -PathType Container)) {
            $nested = $null
            if (Test-Path -LiteralPath $modsFolder) {
                $nested = Get-ChildItem -Path (Join-Path $modsFolder "*\$name"), (Join-Path $modsFolder "*\*\$name") -Directory -ErrorAction SilentlyContinue | Select-Object -First 1
            }
            if ($nested -and -not $m.Optional) {
                Say-Bad "${name}: in the wrong place, one folder too deep: $($nested.FullName)" "Close the game and move the folder '$($nested.FullName)' to '$modsFolder'."
            } elseif ($m.Optional) {
                Say-Info "${name}: not installed. That's fine, it's optional (smoother driving)."
            } else {
                Say-Bad "${name}: not installed" $reinstall
            }
            continue
        }
        $want = $expected[$name]
        $have = @{}
        foreach ($f in Get-ChildItem -LiteralPath $dir -Recurse -File -Force) {
            $have[($name + $f.FullName.Substring($dir.Length)).Replace('\', '/')] = $f.FullName
        }
        $missing = @($want.Keys | Where-Object { -not $have.ContainsKey($_) } | Sort-Object)
        $changed = @($want.Keys | Where-Object { $have.ContainsKey($_) -and -not (Get-Print $have[$_]).StartsWith($want[$_]) } | Sort-Object)
        # Only extra files the game would load matter
        $extra = @($have.Keys | Where-Object { -not $want.ContainsKey($_) -and $_ -match '\.(lua|jar|txt|json|xml|info)$' } | Sort-Object)
        if ($missing.Count + $changed.Count + $extra.Count -eq 0) {
            Say-Ok "${name}: all $($want.Count) files correct"
            $good += $name
            continue
        }
        if ($missing.Count -eq $want.Count -and (Test-Path -LiteralPath (Join-Path $dir $name))) {
            Say-Bad "${name}: folder inside a folder ($name\$name)" $reinstall
            continue
        }
        $parts = @()
        if ($missing.Count) { $parts += "$($missing.Count) missing" }
        if ($changed.Count) { $parts += "$($changed.Count) old or damaged" }
        if ($extra.Count)   { $parts += "$($extra.Count) that should not be there" }
        Say-Bad "${name}: $($parts -join ', ') (of $($want.Count) files)" $reinstall
        foreach ($p in @($missing + $changed + $extra | Select-Object -First 4)) { Write-Host "           $p" -ForegroundColor DarkGray }
    }

    Write-Host ''
    Write-Host '2. Old folders' -ForegroundColor Cyan
    $old = @('ViewpointMaskFix', 'ZombieLookTest', 'StutterTimes' | Where-Object { Test-Path -LiteralPath (Join-Path $modsFolder $_) })
    if ($old.Count) { foreach ($o in $old) { Say-Warn "${o}: no longer used. Close the game and delete $(Join-Path $modsFolder $o)" } }
    else { Say-Ok 'None left over' }

    Write-Host ''
    Write-Host '3. Turned on in the main menu' -ForegroundColor Cyan
    if ($null -eq $menu) {
        Say-Bad 'No main menu mod list found yet' "Start the game once, open Mods, turn on ViewpointZombieFix ('Viewpoint Zombie Fix') and FenceLungeCrashFix ('Fence Lunge Crash Fix'), then close the game."
    } else {
        foreach ($id in @('ZombieBuddy', 'Viewpoint') + @($Mods | Where-Object { $_.Menu } | ForEach-Object { $_.Folder })) {
            $opt = @($Mods | Where-Object { $_.Folder -eq $id -and $_.Optional }).Count -gt 0
            if ($menu -ccontains $id) { Say-Ok "${id}: on" }
            elseif ($opt) { if (Test-Path -LiteralPath (Join-Path $modsFolder $id)) { Say-Info "${id}: installed but off (optional)" } }
            else { Say-Bad "${id}: off" "In the main menu, open Mods, turn on '$id', then close the game completely and start it again." }
        }
        Say-Info 'The other four mods can stay off here. The server turns them on when you join.'
        foreach ($id in @($menu | Where-Object { $_ -eq 'ViewpointRoofs' -or $_ -like 'Tomb*' })) {
            Say-Warn "${id}: on, but our server doesn't use it and it causes problems. Turn it off in Mods and restart the game."
        }
    }

    Write-Host ''
    Write-Host '4. ZombieBuddy (runs the Java mods)' -ForegroundColor Cyan
    $steam = $null
    foreach ($k in 'HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam') {
        $p = Get-ItemProperty -Path $k -ErrorAction SilentlyContinue
        if ($p -and -not $steam) { $steam = if ($p.PSObject.Properties['SteamPath']) { $p.SteamPath } elseif ($p.PSObject.Properties['InstallPath']) { $p.InstallPath } }
    }
    $libs = @()
    if ($steam) {
        $libs += $steam
        $vdf = Join-Path $steam 'steamapps\libraryfolders.vdf'
        if (Test-Path -LiteralPath $vdf) { foreach ($x in [regex]::Matches((Read-Shared $vdf), '"path"\s+"([^"]+)"')) { $libs += $x.Groups[1].Value.Replace('\\', '\') } }
    }
    $workshop = @($libs | ForEach-Object { "$_\steamapps\workshop\content\108600" } | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -Unique)
    if (-not $workshop.Count) {
        Say-Warn "Couldn't find your Steam Workshop folder, so ZombieBuddy and Viewpoint weren't checked."
    } else {
        foreach ($w in @(@('ZombieBuddy', '3619862853'), @('Viewpoint', '3809306528'))) {
            if (@($workshop | Where-Object { Test-Path -LiteralPath (Join-Path $_ "$($w[1])\mods") }).Count) { Say-Ok "$($w[0]): downloaded from the Workshop" }
            else { Say-Bad "$($w[0]): not downloaded" "Subscribe to the server's mod collection on Steam and wait for every download to finish." }
        }
    }
    $approvals = $null
    $file = Join-Path $env:USERPROFILE '.zombie_buddy\mod_approvals.json'
    if (Test-Path -LiteralPath $file) { try { $approvals = @((Read-Shared $file | ConvertFrom-Json).mods) } catch { $approvals = $null } }
    $log = $null
    $console = Join-Path $ZomboidFolder 'console.txt'
    if (Test-Path -LiteralPath $console) { $log = Read-Shared $console }
    foreach ($m in $Mods | Where-Object { $_.Menu -and $good -contains $_.Folder }) {
        $id = $m.Folder
        $jar = Get-Print (Join-Path $modsFolder "$id\42\media\java\client\$id.jar")
        $seen = @($approvals | Where-Object { $_ -and $_.jar_hash -eq $jar })
        if ($seen.Count -and @($seen | Where-Object { $_.decision -eq $false }).Count) {
            Say-Bad "${id}: blocked in ZombieBuddy" "ZombieBuddy is blocking '$id'. Allow it in ZombieBuddy's settings in the game, then restart. If you can't find it, send a screenshot of this window."
        } elseif ($log -and $log.Contains("[$id] loaded")) {
            Say-Ok "${id}: loaded the last time you started the game"
        } elseif ($seen.Count) {
            Say-Info "${id}: allowed, but it didn't load in your last game start. Normal if you only just installed it or turned it on. Start the game, then run this again."
        } else {
            Say-Info "${id}: not allowed yet. When you start the game, ZombieBuddy will ask. Choose to allow it."
        }
    }

    Write-Host ''
    if ($script:Fixes.Count) {
        Write-Host "NOT READY: $($script:Fixes.Count) thing(s) to fix" -ForegroundColor Red
        $n = 0
        foreach ($f in $script:Fixes) { $n++; Write-Host "  $n. $f" }
        Write-Host ''
        Write-Host 'Fix these, then run this again. Missing a zip, or stuck? Send whoever runs the server a screenshot of this window.'
        Close-Script 1
    }
    if ($script:Warnings) { Write-Host "Our mods are installed correctly, with $($script:Warnings) warning(s) above worth fixing." -ForegroundColor Yellow }
    else { Write-Host 'ALL GOOD: our mods are installed correctly.' -ForegroundColor Green }
    Write-Host "This doesn't check the other Workshop mods. Make sure Steam has finished all its downloads."
    Close-Script 0
} catch {
    Write-Host ''
    Write-Host "The check itself failed: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host 'This does not mean your mods are wrong. Send whoever runs the server a screenshot of this window.'
    Close-Script 2
}
