import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows6_0 : Holds (rowTest 6) 0 8 := @tile (rowTest 6) 0 8 (by kernel_check_true)

private theorem tile_rows6_8 : Holds (rowTest 6) 8 16 := @tile (rowTest 6) 8 8 (by kernel_check_true)

private theorem tile_rows6_16 : Holds (rowTest 6) 16 24 := @tile (rowTest 6) 16 8 (by kernel_check_true)

private theorem tile_rows6_24 : Holds (rowTest 6) 24 32 := @tile (rowTest 6) 24 8 (by kernel_check_true)

private theorem tile_rows6_32 : Holds (rowTest 6) 32 40 := @tile (rowTest 6) 32 8 (by kernel_check_true)

private theorem tile_rows6_40 : Holds (rowTest 6) 40 48 := @tile (rowTest 6) 40 8 (by kernel_check_true)

private theorem tile_rows6_48 : Holds (rowTest 6) 48 56 := @tile (rowTest 6) 48 8 (by kernel_check_true)

private theorem tile_rows6_56 : Holds (rowTest 6) 56 64 := @tile (rowTest 6) 56 8 (by kernel_check_true)

private theorem tile_rows6_64 : Holds (rowTest 6) 64 72 := @tile (rowTest 6) 64 8 (by kernel_check_true)

private theorem tile_rows6_72 : Holds (rowTest 6) 72 80 := @tile (rowTest 6) 72 8 (by kernel_check_true)

private theorem tile_rows6_80 : Holds (rowTest 6) 80 88 := @tile (rowTest 6) 80 8 (by kernel_check_true)

private theorem tile_rows6_88 : Holds (rowTest 6) 88 96 := @tile (rowTest 6) 88 8 (by kernel_check_true)

private theorem tile_rows6_96 : Holds (rowTest 6) 96 104 := @tile (rowTest 6) 96 8 (by kernel_check_true)

private theorem tile_rows6_104 : Holds (rowTest 6) 104 112 := @tile (rowTest 6) 104 8 (by kernel_check_true)

private theorem tile_rows6_112 : Holds (rowTest 6) 112 120 := @tile (rowTest 6) 112 8 (by kernel_check_true)

private theorem tile_rows6_120 : Holds (rowTest 6) 120 128 := @tile (rowTest 6) 120 8 (by kernel_check_true)

private theorem tile_rows6_128 : Holds (rowTest 6) 128 136 := @tile (rowTest 6) 128 8 (by kernel_check_true)

private theorem tile_rows6_136 : Holds (rowTest 6) 136 144 := @tile (rowTest 6) 136 8 (by kernel_check_true)

private theorem tile_rows6_144 : Holds (rowTest 6) 144 152 := @tile (rowTest 6) 144 8 (by kernel_check_true)

private theorem tile_rows6_152 : Holds (rowTest 6) 152 160 := @tile (rowTest 6) 152 8 (by kernel_check_true)

private theorem tile_rows6_160 : Holds (rowTest 6) 160 168 := @tile (rowTest 6) 160 8 (by kernel_check_true)

private theorem tile_rows6_168 : Holds (rowTest 6) 168 176 := @tile (rowTest 6) 168 8 (by kernel_check_true)

private theorem tile_rows6_176 : Holds (rowTest 6) 176 184 := @tile (rowTest 6) 176 8 (by kernel_check_true)

private theorem tile_rows6_184 : Holds (rowTest 6) 184 192 := @tile (rowTest 6) 184 8 (by kernel_check_true)

private theorem tile_rows6_192 : Holds (rowTest 6) 192 200 := @tile (rowTest 6) 192 8 (by kernel_check_true)

private theorem tile_rows6_200 : Holds (rowTest 6) 200 208 := @tile (rowTest 6) 200 8 (by kernel_check_true)

private theorem tile_rows6_208 : Holds (rowTest 6) 208 216 := @tile (rowTest 6) 208 8 (by kernel_check_true)

private theorem tile_rows6_216 : Holds (rowTest 6) 216 224 := @tile (rowTest 6) 216 8 (by kernel_check_true)

private theorem tile_rows6_224 : Holds (rowTest 6) 224 232 := @tile (rowTest 6) 224 8 (by kernel_check_true)

private theorem tile_rows6_232 : Holds (rowTest 6) 232 240 := @tile (rowTest 6) 232 8 (by kernel_check_true)

private theorem tile_rows6_240 : Holds (rowTest 6) 240 248 := @tile (rowTest 6) 240 8 (by kernel_check_true)

private theorem tile_rows6_248 : Holds (rowTest 6) 248 256 := @tile (rowTest 6) 248 8 (by kernel_check_true)

private theorem tile_rows6_256 : Holds (rowTest 6) 256 264 := @tile (rowTest 6) 256 8 (by kernel_check_true)

private theorem tile_rows6_264 : Holds (rowTest 6) 264 272 := @tile (rowTest 6) 264 8 (by kernel_check_true)

private theorem tile_rows6_272 : Holds (rowTest 6) 272 280 := @tile (rowTest 6) 272 8 (by kernel_check_true)

private theorem tile_rows6_280 : Holds (rowTest 6) 280 288 := @tile (rowTest 6) 280 8 (by kernel_check_true)

private theorem tile_rows6_288 : Holds (rowTest 6) 288 296 := @tile (rowTest 6) 288 8 (by kernel_check_true)

private theorem tile_rows6_296 : Holds (rowTest 6) 296 304 := @tile (rowTest 6) 296 8 (by kernel_check_true)

private theorem tile_rows6_304 : Holds (rowTest 6) 304 312 := @tile (rowTest 6) 304 8 (by kernel_check_true)

private theorem tile_rows6_312 : Holds (rowTest 6) 312 320 := @tile (rowTest 6) 312 8 (by kernel_check_true)

theorem rows6_0 : Holds (rowTest 6) 0 320 :=
  (join (join (join (join (join tile_rows6_0 tile_rows6_8) (join tile_rows6_16 (join tile_rows6_24 tile_rows6_32))) (join (join tile_rows6_40 tile_rows6_48) (join tile_rows6_56 (join tile_rows6_64 tile_rows6_72)))) (join (join (join tile_rows6_80 tile_rows6_88) (join tile_rows6_96 (join tile_rows6_104 tile_rows6_112))) (join (join tile_rows6_120 tile_rows6_128) (join tile_rows6_136 (join tile_rows6_144 tile_rows6_152))))) (join (join (join (join tile_rows6_160 tile_rows6_168) (join tile_rows6_176 (join tile_rows6_184 tile_rows6_192))) (join (join tile_rows6_200 tile_rows6_208) (join tile_rows6_216 (join tile_rows6_224 tile_rows6_232)))) (join (join (join tile_rows6_240 tile_rows6_248) (join tile_rows6_256 (join tile_rows6_264 tile_rows6_272))) (join (join tile_rows6_280 tile_rows6_288) (join tile_rows6_296 (join tile_rows6_304 tile_rows6_312))))))

end Levine.SpaceCensus.Archive
