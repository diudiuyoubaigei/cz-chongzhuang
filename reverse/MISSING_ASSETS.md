# Kaetram v3.3.3 素材差异清单（相对旧开源版 Kaetram-Open）

> 旧基线：`Kaetram-Open`（github.com/Kaetram/Kaetram-Open），`packages/client/public/img`
> 新基线：Steam 商业版 **Kaetram v3.3.3** 客户端的解包产物（本目录 `png/`、`audio/`、`fonts/`）

## 比对口径

新版导入文件带哈希后缀，已归一化。旧版每个文件按 **md5（像素内容）** 与新版比对：
同名即视为存在；内容相同但文件名不同记为「改名」；内容与名称都不同才记为「真正缺失」。
这样可避免把「改名」误判成「删除」。

## 1. 总量对比

| 类别 | 旧版 | 新版 | 新版新增 | 旧版独有 |
|---|---|---|---|---|
| `clouds` | 0 | 11 | +11 | --11 |
| `flags` | 3 | 0 | +-3 | -3 |
| `icons` | 8 | 18 | +10 | --10 |
| `interface` | 90 | 1467 | +1377 | --1377 |
| `lights` | 0 | 1 | +1 | --1 |
| `overlays` | 1 | 1 | +0 | -0 |
| `particles` | 0 | 9 | +9 | --9 |
| `root` | 4 | 18 | +14 | --14 |
| `sprites` | 6 | 9 | +3 | --3 |
| `sprites/ambient` | 0 | 5 | +5 | --5 |
| `sprites/bosses` | 0 | 26 | +26 | --26 |
| `sprites/bushes` | 11 | 35 | +24 | --24 |
| `sprites/crowns` | 11 | 27 | +16 | --16 |
| `sprites/cursors` | 14 | 30 | +16 | --16 |
| `sprites/decorations` | 0 | 461 | +461 | --461 |
| `sprites/effectentity` | 1 | 78 | +77 | --77 |
| `sprites/effects` | 31 | 196 | +165 | --165 |
| `sprites/enchantments` | 0 | 68 | +68 | --68 |
| `sprites/fishspots` | 5 | 16 | +11 | --11 |
| `sprites/items` | 617 | 2465 | +1848 | --1848 |
| `sprites/misc` | 0 | 7 | +7 | --7 |
| `sprites/mobs` | 166 | 238 | +72 | --72 |
| `sprites/mobs_normal` | 0 | 1 | +1 | --1 |
| `sprites/npcs` | 77 | 170 | +93 | --93 |
| `sprites/objects` | 5 | 6 | +1 | --1 |
| `sprites/pets` | 3 | 107 | +104 | --104 |
| `sprites/pieces` | 0 | 1434 | +1434 | --1434 |
| `sprites/player` | 269 | 1914 | +1645 | --1645 |
| `sprites/projectiles` | 33 | 101 | +68 | --68 |
| `sprites/rocks` | 20 | 34 | +14 | --14 |
| `sprites/skills` | 20 | 29 | +9 | --9 |
| `sprites/sparks` | 0 | 6 | +6 | --6 |
| `sprites/trees` | 27 | 52 | +25 | --25 |
| `sprites/vehicles` | 0 | 32 | +32 | --32 |
| `sprites/weather` | 0 | 1 | +1 | --1 |
| `tilesets` | 6 | 184 | +178 | --178 |

## 2. 旧版有、新版缺失的素材

> 已按内容哈希复核：**0 个为改名**（新版仍存在，只是文件名不同），**349 个为真正缺失**。

### 2.1 真正缺失（按类别）

#### `flags` — 缺失 3 个

```
american.png
canada.png
france.png
```

#### `icons` — 缺失 8 个

```
android-chrome-1024x1024.png
android-chrome-192x192.png
android-chrome-512x512.png
logo-border-1024x1024.png
mstile-144x144.png
mstile-150x150.png
mstile-310x310.png
mstile-70x70.png
```

#### `interface` — 缺失 27 个

```
abilityicons.png
armourskin.png
bank.png
banners-outline.png
button-active.png
chatbox.png
container-fancy-button.png
container-fancy.png
container.png
containers.png
dialog.png
frames.png
image.png
input-active.png
input-error.png
input.png
item-slot.png
leaderboards.png
mapframe.png
menu.png
pointer.png
quests.png
skillslots.png
splitbanners.png
spritesheet.png
tab-active.png
trade.png
```

#### `root` — 缺失 2 个

```
hand.png
pointer.png
```

#### `sprites/bushes` — 缺失 1 个

```
treestump1.png
```

#### `sprites/crowns` — 缺失 7 个

```
bronzemedal.png
goldmedal.png
silvermedal.png
tier4.png
tier5.png
tier6.png
tier7.png
```

#### `sprites/effects` — 缺失 14 个

```
accuracy.png
accuracysuper.png
archery.png
archerysuper.png
burn.png
defense.png
defensesuper.png
freeze.png
heal2.png
magic.png
magicsuper.png
provocation.png
strength.png
strengthsuper.png
```

#### `sprites/items` — 缺失 191 个

```
ashworm.png
avocado.png
basilbowlmedium.png
basilpowder.png
basilshaker.png
bayleavesbottle.png
bayleavesbowlmedium.png
beer.png
berylgoldring.png
berylpendant.png
berylsilverring.png
blackpepperplant.png
blueworm.png
bowbamboo.png
bowdeuteranom.png
boweggplant.png
bowfleshflinger.png
bowiceicemaybe.png
bowillmuscal.png
bowkelpysburden.png
bowmagiccool.png
bowmagichot.png
bowmoon.png
bowocean.png
bowsky.png
bowsun.png
bowswineslayer.png
bowwillowtwine.png
bronzeore.png
bronzering.png
cayennebowlsmall.png
cayennepepper.png
cayenneshaker.png
cinnabararrow.png
cinnamon.png
cinnamonbark.png
cinnamonbowlsmall.png
cinnamonshaker.png
cloth.png
cobaltboots.png
conquerorlegplates.png
crystallegplates.png
cumin.png
cuminbowlsmall.png
cuminshaker.png
cure.png
cursebead.png
diamondring.png
dinosaurarmor.png
dolring.png
element.png
emeraldpendant.png
emeraldring.png
emptyshaker.png
essentialrage.png
etherialblade.png
firearrow.png
fireshot.png
frostring.png
ginderpowderbowlsmall.png
ginger.png
gingerbottle.png
gingerpowder.png
goldring.png
goldring2.png
greenpendant.png
greenworm.png
hemocytelogs.png
horseradishbottle.png
horseradishbowlsmall.png
horseradishsmashedbowlsmall.png
hotsauce.png
iboarrow.png
icearrow.png
icerose.png
ironring.png
lavenderbowlsmall.png
lavenderseeds.png
lavendershaker.png
lightningarrow.png
loveactring.png
manaflask.png
midnightamethystboots.png
midnightamethystchestplate.png
midnightamethysthelm.png
midnightamethystlegplates.png
mineral.png
minitaurchest.png
minitauruschestplate.png
minitaurushelmet.png
minitauruslegboots.png
minitauruslegplates.png
mint.png
mintbowlsmall.png
mustardbottle.png
mustardbowlsmall.png
nightboots.png
nightchestplate.png
nighthelm.png
nightlegplates.png
nisocarrow.png
nisocring.png
paprikabowlsmall.png
paprikapowder.png
paprikashaker.png
pearlpendant.png
pearlring.png
pendant1.png
pendantbronzeberyl.png
pendantbronzeemerald.png
pendantbronzepythar.png
pendantbronzeruby.png
pendantbronzesapphire.png
pendantgoldberyl.png
pendantgoldemerald.png
pendantgoldpythar.png
pendantgoldruby.png
pendantgoldsapphire.png
pendantsilverberyl.png
pendantsilveremerald.png
pendantsilverpythar.png
pendantsilverruby.png
pendantsilversapphire.png
pepper.png
pepperbowlsmall.png
peppershaker.png
pinelogs.png
plunger.png
poisonarrow.png
pythararrow.png
pytharring.png
refinedsapphirelegplates.png
ring1.png
ringbronzeemerald.png
ringbronzepythar.png
ringbronzeruby.png
ringbronzesapphire.png
ringgoldberyl.png
ringgoldpythar.png
ringgoldsapphire.png
ringsilverberyl.png
ringsilveremerald.png
ringsilverpythar.png
ringsilverruby.png
ringsilversapphire.png
rockfish.png
rosemary.png
rosemarybottle.png
rosemarybowlsmall.png
rosemarypowder.png
rubypendant.png
rubyring.png
sage.png
sagebowlsmall.png
sagepowder.png
sageshaker.png
salt.png
saltbowlsmall.png
saltcrystal.png
saltshaker.png
sapphireboots.png
sapphirechestplate.png
sapphirehelm.png
sapphirelegplates.png
sapphirering.png
sausage.png
scholarshat.png
scholarshatgreen.png
scholarshatred.png
scholarshatyellow.png
silverring.png
silverring2.png
slimekinghelmet.png
slimekingrarehelmet.png
slimepurplehelmet.png
slimeredhelmet.png
slimetealhelmet.png
spiritring.png
spoon.png
sproutring.png
taaffeite.png
tamagotchiring.png
topazring.png
vanila.png
vanillabottle.png
vanillabowlsmall.png
watermelonbow.png
woodenbow.png
worm.png
zoncillogs.png
zondullogs.png
```

#### `sprites/mobs` — 缺失 60 个

```
angel.png
beautifullife.png
bee.png
beetle.png
blazespider.png
card.png
card2.png
cat.png
cursedhahoemask.png
cursedjangseung.png
darkregion.png
darkregionillusion.png
devilkazya.png
eliminator.png
enel.png
firespider.png
flaredeathknight.png
fluffy.png
forestdragon.png
ghost.png
greencockroach.png
greenfish.png
hammerman.png
hellspider.png
hongcheol.png
icecrab.png
icegoblin.png
infectedvillager.png
jirisanmoonbear.png
kaonashi.png
lightningseadragon.png
minotaurboss.png
moleking.png
nightmareregion.png
paladin.png
penguin.png
pierrot.png
pirateking.png
poisonspider.png
queenspider.png
rabbitman.png
ramboss.png
redcockroach.png
redelf.png
redfish.png
regionhenchman.png
rhaphidophoridae.png
rudolf.png
santa.png
seadragon.png
shadowregion.png
skydinosaur.png
soybeanbug.png
suicideghost.png
tigerboss.png
whitetiger.png
windguardian copy.png
wolf.png
yellowfish.png
zombie.png
```

#### `sprites/npcs` — 缺失 1 个

```
mojojojonpc.png
```

#### `sprites/player` — 缺失 15 个

```
etherialblade.png
midnightamethystchestplate.png
midnightamethysthelm.png
midnightamethystlegplates.png
minitauruschest.png
minitaurushelmet.png
minitauruslegplates.png
nightchestplate.png
nighthelm.png
nightlegplates.png
sapphirechestplate.png
sapphirehelm.png
sapphirelegplates.png
sentinelegplates.png
spoon.png
```

#### `sprites/projectiles` — 缺失 8 个

```
cinnabararrow.png
firearrow.png
iboarrow.png
icearrow.png
lightningarrow.png
nisocarrow.png
poisonarrow.png
pythararrow.png
```

#### `sprites/rocks` — 缺失 1 个

```
taaffeiterock.png
```

#### `sprites/trees` — 缺失 10 个

```
iceoak2.png
iceoak3.png
iceoak5.png
iceoak6.png
inibti.png
oak4.png
oak5.png
oak6.png
oak7.png
snowoak.png
```

#### `tilesets` — 缺失 1 个

```
tilesheet-6.png
```

**真正缺失合计：349 个图片文件**

### 2.2 改名的文件（同内容，新名 → 旧名）

| 旧版路径 | 新版路径 |
|---|---|
