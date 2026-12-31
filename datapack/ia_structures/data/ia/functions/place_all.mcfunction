# IA island structure placement (Minecraft 1.19.2, Forge)
# Run once as OP or from the server console:  /function ia:place_all
# Uses /place template at coordinates computed from the map's block data so every building
# sits on the real terrain surface (WorldPainter chunks have no vanilla-noise heightmap).
# Jigsaw connector blocks inside templates are removed with setblock so nothing technical shows.

forceload add 176 368
forceload add 192 368
# out_house
place template mvs:out_house/out_house 190 110 368
setblock 192 110 368 minecraft:air

forceload add 176 336
forceload add 176 352
forceload add 192 336
forceload add 192 352
# shed
place template mvs:shed 185 111 351

forceload add 192 336
forceload add 192 352
forceload add 208 336
forceload add 208 352
# house
place template mvs:houses/house 198 110 346

forceload add 192 304
forceload add 192 320
forceload add 192 336
forceload add 208 304
forceload add 208 320
forceload add 208 336
# tall_house
place template mvs:houses/tall_house 200 110 319

forceload add 176 352
forceload add 192 352
# well
place template mvs:well/well_upper 190 110 361
setblock 191 110 361 minecraft:air

forceload add 176 336
forceload add 192 336
# red_stall
place template mvs:stall/red_stall 190 111 339

forceload add 192 368
forceload add 192 384
# gallows
place template mvs:gallows 196 110 375

forceload add 144 144
forceload add 144 160
forceload add 160 144
forceload add 160 160
# barn
place template mvs:houses/barn 155 116 151

forceload add 176 144
# windmill
place template mvs:other_decoration/small_windmill 176 117 145
setblock 178 118 145 minecraft:air

forceload add 128 160
forceload add 128 176
forceload add 144 160
forceload add 144 176
# wooden_wheat_farm
place template mvs:other_decoration/wooden_wheat_farm 138 115 162
setblock 146 116 162 minecraft:air

forceload add 160 160
forceload add 160 176
# wheat_grain_bin
place template mvs:other_decoration/wheat_grain_bin 168 117 170
setblock 168 118 172 minecraft:air

forceload add 128 144
forceload add 144 144
# horse_pen
place template mvs:horse_pen 141 114 147

forceload add 256 416
forceload add 256 432
forceload add 272 416
forceload add 272 432
# lighthouse
place template structory_towers:lighthouse 265 111 430

forceload add 336 128
forceload add 336 144
forceload add 336 160
forceload add 352 128
forceload add 352 144
forceload add 352 160
forceload add 368 128
forceload add 368 144
forceload add 368 160
# old_manor
place template structory:harvest/manor/large1 336 116 141
setblock 336 117 157 minecraft:air
setblock 349 117 171 minecraft:air
setblock 372 117 143 minecraft:air
setblock 366 118 156 minecraft:air
setblock 342 119 152 minecraft:air
setblock 350 119 151 minecraft:air
setblock 356 123 157 minecraft:air
setblock 341 124 157 minecraft:air
setblock 348 124 160 minecraft:air
setblock 352 128 165 minecraft:air
setblock 357 128 156 minecraft:air
setblock 349 129 159 minecraft:air
setblock 351 134 156 minecraft:air

forceload add 208 80
forceload add 208 96
forceload add 224 80
forceload add 224 96
# engineer_tower
place template structory_towers:engineer_workshop 220 116 87

forceload add 400 224
# small_firetower
place template structory_towers:small_firetower 404 117 226

forceload add 144 272
forceload add 144 288
forceload add 160 272
forceload add 160 288
# abandoned_chapel
place template structory:harvest/chapel/church 151 113 282
setblock 151 114 291 minecraft:air
setblock 166 114 291 minecraft:air

forceload add 112 288
forceload add 112 304
forceload add 128 288
forceload add 128 304
forceload add 144 288
forceload add 144 304
# graveyard
place template structory:harvest/chapel/graveyard2 125 115 296

forceload add 272 192
forceload add 272 208
forceload add 288 192
forceload add 288 208
# dense_forest_ruin
place template structory:harvest/manor2/which_witch_is_which 274 112 197

forceload add 224 32
# northern_ruin
place template structory:ruin/northern_ruins/castle1 226 114 33
setblock 226 115 36 minecraft:air
setblock 229 115 33 minecraft:air
setblock 229 115 39 minecraft:air
setblock 232 115 34 minecraft:air
setblock 232 115 36 minecraft:air

forceload add 336 400
forceload add 336 416
forceload add 352 400
forceload add 352 416
# ruin_grassy
place template structory:outcast_villager/ruin1 347 116 402

forceload add 96 288
forceload add 112 288
# abandoned_camp
place template structory:harvest/camp/tent 104 118 291

forceload add 400 272
forceload add 400 288
# pillager_lookout
place template structory_towers:pillager_lookout 401 116 279

forceload add 256 224
forceload add 256 240
# nomad_outpost
place template structory_towers:nomad_outpost 257 112 231

forceload add 176 112
forceload add 192 112
# farmer_outpost
place template structory_towers:farmer_outpost 185 118 115

forceload add 96 224
# small_pillager_tower
place template mvs:small_pillager_tower 98 119 226

forceload add 336 352
forceload add 336 368
forceload add 352 352
forceload add 352 368
# castle_ruins
place template mvs:ruins/castle_ruins 342 117 352

forceload add 144 336
forceload add 160 336
# small_ruin
place template mvs:ruins/small_ruin 150 114 338

forceload add 384 144
forceload add 384 160
forceload add 384 176
forceload add 400 144
forceload add 400 160
forceload add 400 176
forceload add 416 144
forceload add 416 160
forceload add 416 176
# ruined_beacon
place template mvs:ruins/ruined_beacon 398 115 157

forceload add 320 288
forceload add 320 304
forceload add 336 288
forceload add 336 304
# campsite
place template mvs:other_decoration/campsite 321 117 294

forceload add 448 336
forceload add 448 352
forceload add 464 336
forceload add 464 352
# stone_pillars
place template mvs:ruins/stone_pillars 454 110 340

forceload add 304 304
forceload add 304 320
forceload add 304 336
forceload add 320 304
forceload add 320 320
forceload add 320 336
forceload add 336 304
forceload add 336 320
forceload add 336 336
# log_ruin
place template mvs:ruins/log_ruin 315 118 315

forceload add 288 432
forceload add 288 448
forceload add 304 432
forceload add 304 448
# beach_bar
place template mvs:beach_bar 294 111 445

forceload add 224 384
forceload add 240 384
# boat
place template structory:outcast_villager/boat/3/top 236 61 384
setblock 238 62 388 minecraft:air

forceload remove 96 224
forceload remove 96 288
forceload remove 112 288
forceload remove 112 304
forceload remove 128 144
forceload remove 128 160
forceload remove 128 176
forceload remove 128 288
forceload remove 128 304
forceload remove 144 144
forceload remove 144 160
forceload remove 144 176
forceload remove 144 272
forceload remove 144 288
forceload remove 144 304
forceload remove 144 336
forceload remove 160 144
forceload remove 160 160
forceload remove 160 176
forceload remove 160 272
forceload remove 160 288
forceload remove 160 336
forceload remove 176 112
forceload remove 176 144
forceload remove 176 336
forceload remove 176 352
forceload remove 176 368
forceload remove 192 112
forceload remove 192 304
forceload remove 192 320
forceload remove 192 336
forceload remove 192 352
forceload remove 192 368
forceload remove 192 384
forceload remove 208 80
forceload remove 208 96
forceload remove 208 304
forceload remove 208 320
forceload remove 208 336
forceload remove 208 352
forceload remove 224 32
forceload remove 224 80
forceload remove 224 96
forceload remove 224 384
forceload remove 240 384
forceload remove 256 224
forceload remove 256 240
forceload remove 256 416
forceload remove 256 432
forceload remove 272 192
forceload remove 272 208
forceload remove 272 416
forceload remove 272 432
forceload remove 288 192
forceload remove 288 208
forceload remove 288 432
forceload remove 288 448
forceload remove 304 304
forceload remove 304 320
forceload remove 304 336
forceload remove 304 432
forceload remove 304 448
forceload remove 320 288
forceload remove 320 304
forceload remove 320 320
forceload remove 320 336
forceload remove 336 128
forceload remove 336 144
forceload remove 336 160
forceload remove 336 288
forceload remove 336 304
forceload remove 336 320
forceload remove 336 336
forceload remove 336 352
forceload remove 336 368
forceload remove 336 400
forceload remove 336 416
forceload remove 352 128
forceload remove 352 144
forceload remove 352 160
forceload remove 352 352
forceload remove 352 368
forceload remove 352 400
forceload remove 352 416
forceload remove 368 128
forceload remove 368 144
forceload remove 368 160
forceload remove 384 144
forceload remove 384 160
forceload remove 384 176
forceload remove 400 144
forceload remove 400 160
forceload remove 400 176
forceload remove 400 224
forceload remove 400 272
forceload remove 400 288
forceload remove 416 144
forceload remove 416 160
forceload remove 416 176
forceload remove 448 336
forceload remove 448 352
forceload remove 464 336
forceload remove 464 352
