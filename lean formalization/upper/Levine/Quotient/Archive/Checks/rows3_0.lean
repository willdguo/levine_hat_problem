import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows3_0 : Holds (rowTest 3) 0 8 := @tile (rowTest 3) 0 8 (by decide)

private theorem tile_rows3_8 : Holds (rowTest 3) 8 16 := @tile (rowTest 3) 8 8 (by decide)

private theorem tile_rows3_16 : Holds (rowTest 3) 16 24 := @tile (rowTest 3) 16 8 (by decide)

private theorem tile_rows3_24 : Holds (rowTest 3) 24 32 := @tile (rowTest 3) 24 8 (by decide)

private theorem tile_rows3_32 : Holds (rowTest 3) 32 40 := @tile (rowTest 3) 32 8 (by decide)

private theorem tile_rows3_40 : Holds (rowTest 3) 40 48 := @tile (rowTest 3) 40 8 (by decide)

private theorem tile_rows3_48 : Holds (rowTest 3) 48 56 := @tile (rowTest 3) 48 8 (by decide)

private theorem tile_rows3_56 : Holds (rowTest 3) 56 64 := @tile (rowTest 3) 56 8 (by decide)

private theorem tile_rows3_64 : Holds (rowTest 3) 64 72 := @tile (rowTest 3) 64 8 (by decide)

private theorem tile_rows3_72 : Holds (rowTest 3) 72 80 := @tile (rowTest 3) 72 8 (by decide)

private theorem tile_rows3_80 : Holds (rowTest 3) 80 88 := @tile (rowTest 3) 80 8 (by decide)

private theorem tile_rows3_88 : Holds (rowTest 3) 88 96 := @tile (rowTest 3) 88 8 (by decide)

private theorem tile_rows3_96 : Holds (rowTest 3) 96 104 := @tile (rowTest 3) 96 8 (by decide)

private theorem tile_rows3_104 : Holds (rowTest 3) 104 112 := @tile (rowTest 3) 104 8 (by decide)

private theorem tile_rows3_112 : Holds (rowTest 3) 112 120 := @tile (rowTest 3) 112 8 (by decide)

private theorem tile_rows3_120 : Holds (rowTest 3) 120 128 := @tile (rowTest 3) 120 8 (by decide)

private theorem tile_rows3_128 : Holds (rowTest 3) 128 136 := @tile (rowTest 3) 128 8 (by decide)

private theorem tile_rows3_136 : Holds (rowTest 3) 136 144 := @tile (rowTest 3) 136 8 (by decide)

private theorem tile_rows3_144 : Holds (rowTest 3) 144 152 := @tile (rowTest 3) 144 8 (by decide)

private theorem tile_rows3_152 : Holds (rowTest 3) 152 160 := @tile (rowTest 3) 152 8 (by decide)

private theorem tile_rows3_160 : Holds (rowTest 3) 160 168 := @tile (rowTest 3) 160 8 (by decide)

private theorem tile_rows3_168 : Holds (rowTest 3) 168 176 := @tile (rowTest 3) 168 8 (by decide)

private theorem tile_rows3_176 : Holds (rowTest 3) 176 184 := @tile (rowTest 3) 176 8 (by decide)

private theorem tile_rows3_184 : Holds (rowTest 3) 184 192 := @tile (rowTest 3) 184 8 (by decide)

private theorem tile_rows3_192 : Holds (rowTest 3) 192 200 := @tile (rowTest 3) 192 8 (by decide)

private theorem tile_rows3_200 : Holds (rowTest 3) 200 208 := @tile (rowTest 3) 200 8 (by decide)

private theorem tile_rows3_208 : Holds (rowTest 3) 208 216 := @tile (rowTest 3) 208 8 (by decide)

private theorem tile_rows3_216 : Holds (rowTest 3) 216 224 := @tile (rowTest 3) 216 8 (by decide)

private theorem tile_rows3_224 : Holds (rowTest 3) 224 232 := @tile (rowTest 3) 224 8 (by decide)

private theorem tile_rows3_232 : Holds (rowTest 3) 232 240 := @tile (rowTest 3) 232 8 (by decide)

private theorem tile_rows3_240 : Holds (rowTest 3) 240 248 := @tile (rowTest 3) 240 8 (by decide)

private theorem tile_rows3_248 : Holds (rowTest 3) 248 256 := @tile (rowTest 3) 248 8 (by decide)

private theorem tile_rows3_256 : Holds (rowTest 3) 256 264 := @tile (rowTest 3) 256 8 (by decide)

private theorem tile_rows3_264 : Holds (rowTest 3) 264 272 := @tile (rowTest 3) 264 8 (by decide)

private theorem tile_rows3_272 : Holds (rowTest 3) 272 280 := @tile (rowTest 3) 272 8 (by decide)

private theorem tile_rows3_280 : Holds (rowTest 3) 280 288 := @tile (rowTest 3) 280 8 (by decide)

private theorem tile_rows3_288 : Holds (rowTest 3) 288 296 := @tile (rowTest 3) 288 8 (by decide)

private theorem tile_rows3_296 : Holds (rowTest 3) 296 304 := @tile (rowTest 3) 296 8 (by decide)

private theorem tile_rows3_304 : Holds (rowTest 3) 304 312 := @tile (rowTest 3) 304 8 (by decide)

private theorem tile_rows3_312 : Holds (rowTest 3) 312 320 := @tile (rowTest 3) 312 8 (by decide)

theorem rows3_0 : Holds (rowTest 3) 0 320 :=
  (join (join (join (join (join tile_rows3_0 tile_rows3_8) (join tile_rows3_16 (join tile_rows3_24 tile_rows3_32))) (join (join tile_rows3_40 tile_rows3_48) (join tile_rows3_56 (join tile_rows3_64 tile_rows3_72)))) (join (join (join tile_rows3_80 tile_rows3_88) (join tile_rows3_96 (join tile_rows3_104 tile_rows3_112))) (join (join tile_rows3_120 tile_rows3_128) (join tile_rows3_136 (join tile_rows3_144 tile_rows3_152))))) (join (join (join (join tile_rows3_160 tile_rows3_168) (join tile_rows3_176 (join tile_rows3_184 tile_rows3_192))) (join (join tile_rows3_200 tile_rows3_208) (join tile_rows3_216 (join tile_rows3_224 tile_rows3_232)))) (join (join (join tile_rows3_240 tile_rows3_248) (join tile_rows3_256 (join tile_rows3_264 tile_rows3_272))) (join (join tile_rows3_280 tile_rows3_288) (join tile_rows3_296 (join tile_rows3_304 tile_rows3_312))))))

end Levine.SpaceCensus.Archive
