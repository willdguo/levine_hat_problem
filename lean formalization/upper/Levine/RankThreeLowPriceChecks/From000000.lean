import Levine.RankThreeLowModel
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile0 : Holds test 0 1 :=
  @tile test 0 1 (by kernel_check_true)

private theorem tile1 : Holds test 1 2 :=
  @tile test 1 1 (by kernel_check_true)

private theorem tile2 : Holds test 2 3 :=
  @tile test 2 1 (by kernel_check_true)

private theorem tile3 : Holds test 3 4 :=
  @tile test 3 1 (by kernel_check_true)

private theorem tile4 : Holds test 4 5 :=
  @tile test 4 1 (by kernel_check_true)

private theorem tile5 : Holds test 5 6 :=
  @tile test 5 1 (by kernel_check_true)

private theorem tile6 : Holds test 6 7 :=
  @tile test 6 1 (by kernel_check_true)

private theorem tile7 : Holds test 7 8 :=
  @tile test 7 1 (by kernel_check_true)

private theorem tile8 : Holds test 8 9 :=
  @tile test 8 1 (by kernel_check_true)

private theorem tile9 : Holds test 9 10 :=
  @tile test 9 1 (by kernel_check_true)

private theorem tile10 : Holds test 10 11 :=
  @tile test 10 1 (by kernel_check_true)

private theorem tile11 : Holds test 11 12 :=
  @tile test 11 1 (by kernel_check_true)

private theorem tile12 : Holds test 12 16 :=
  @tile test 12 4 (by kernel_check_true)

private theorem tile16 : Holds test 16 20 :=
  @tile test 16 4 (by kernel_check_true)

private theorem tile20 : Holds test 20 24 :=
  @tile test 20 4 (by kernel_check_true)

private theorem tile24 : Holds test 24 28 :=
  @tile test 24 4 (by kernel_check_true)

private theorem tile28 : Holds test 28 32 :=
  @tile test 28 4 (by kernel_check_true)

private theorem tile32 : Holds test 32 36 :=
  @tile test 32 4 (by kernel_check_true)

private theorem tile36 : Holds test 36 40 :=
  @tile test 36 4 (by kernel_check_true)

private theorem tile40 : Holds test 40 44 :=
  @tile test 40 4 (by kernel_check_true)

private theorem tile44 : Holds test 44 48 :=
  @tile test 44 4 (by kernel_check_true)

private theorem tile48 : Holds test 48 52 :=
  @tile test 48 4 (by kernel_check_true)

private theorem tile52 : Holds test 52 56 :=
  @tile test 52 4 (by kernel_check_true)

private theorem tile56 : Holds test 56 60 :=
  @tile test 56 4 (by kernel_check_true)

private theorem tile60 : Holds test 60 64 :=
  @tile test 60 4 (by kernel_check_true)

private theorem tile64 : Holds test 64 68 :=
  @tile test 64 4 (by kernel_check_true)

private theorem tile68 : Holds test 68 72 :=
  @tile test 68 4 (by kernel_check_true)

private theorem tile72 : Holds test 72 76 :=
  @tile test 72 4 (by kernel_check_true)

private theorem tile76 : Holds test 76 80 :=
  @tile test 76 4 (by kernel_check_true)

private theorem tile80 : Holds test 80 84 :=
  @tile test 80 4 (by kernel_check_true)

private theorem tile84 : Holds test 84 88 :=
  @tile test 84 4 (by kernel_check_true)

private theorem tile88 : Holds test 88 92 :=
  @tile test 88 4 (by kernel_check_true)

private theorem tile92 : Holds test 92 96 :=
  @tile test 92 4 (by kernel_check_true)

private theorem tile96 : Holds test 96 100 :=
  @tile test 96 4 (by kernel_check_true)

private theorem tile100 : Holds test 100 104 :=
  @tile test 100 4 (by kernel_check_true)

private theorem tile104 : Holds test 104 108 :=
  @tile test 104 4 (by kernel_check_true)

private theorem tile108 : Holds test 108 112 :=
  @tile test 108 4 (by kernel_check_true)

private theorem tile112 : Holds test 112 116 :=
  @tile test 112 4 (by kernel_check_true)

private theorem tile116 : Holds test 116 120 :=
  @tile test 116 4 (by kernel_check_true)

private theorem tile120 : Holds test 120 124 :=
  @tile test 120 4 (by kernel_check_true)

private theorem tile124 : Holds test 124 125 :=
  @tile test 124 1 (by kernel_check_true)

private theorem tile125 : Holds test 125 126 :=
  @tile test 125 1 (by kernel_check_true)

private theorem tile126 : Holds test 126 127 :=
  @tile test 126 1 (by kernel_check_true)

private theorem tile127 : Holds test 127 128 :=
  @tile test 127 1 (by kernel_check_true)

private theorem tile128 : Holds test 128 132 :=
  @tile test 128 4 (by kernel_check_true)

private theorem tile132 : Holds test 132 136 :=
  @tile test 132 4 (by kernel_check_true)

private theorem tile136 : Holds test 136 140 :=
  @tile test 136 4 (by kernel_check_true)

private theorem tile140 : Holds test 140 144 :=
  @tile test 140 4 (by kernel_check_true)

private theorem tile144 : Holds test 144 148 :=
  @tile test 144 4 (by kernel_check_true)

private theorem tile148 : Holds test 148 152 :=
  @tile test 148 4 (by kernel_check_true)

private theorem tile152 : Holds test 152 156 :=
  @tile test 152 4 (by kernel_check_true)

private theorem tile156 : Holds test 156 160 :=
  @tile test 156 4 (by kernel_check_true)

private theorem tile160 : Holds test 160 164 :=
  @tile test 160 4 (by kernel_check_true)

private theorem tile164 : Holds test 164 168 :=
  @tile test 164 4 (by kernel_check_true)

private theorem tile168 : Holds test 168 172 :=
  @tile test 168 4 (by kernel_check_true)

private theorem tile172 : Holds test 172 176 :=
  @tile test 172 4 (by kernel_check_true)

private theorem tile176 : Holds test 176 180 :=
  @tile test 176 4 (by kernel_check_true)

private theorem tile180 : Holds test 180 184 :=
  @tile test 180 4 (by kernel_check_true)

private theorem tile184 : Holds test 184 188 :=
  @tile test 184 4 (by kernel_check_true)

private theorem tile188 : Holds test 188 192 :=
  @tile test 188 4 (by kernel_check_true)

private theorem tile192 : Holds test 192 196 :=
  @tile test 192 4 (by kernel_check_true)

private theorem tile196 : Holds test 196 200 :=
  @tile test 196 4 (by kernel_check_true)

private theorem tile200 : Holds test 200 204 :=
  @tile test 200 4 (by kernel_check_true)

private theorem tile204 : Holds test 204 208 :=
  @tile test 204 4 (by kernel_check_true)

private theorem tile208 : Holds test 208 212 :=
  @tile test 208 4 (by kernel_check_true)

private theorem tile212 : Holds test 212 216 :=
  @tile test 212 4 (by kernel_check_true)

private theorem tile216 : Holds test 216 220 :=
  @tile test 216 4 (by kernel_check_true)

private theorem tile220 : Holds test 220 224 :=
  @tile test 220 4 (by kernel_check_true)

private theorem tile224 : Holds test 224 228 :=
  @tile test 224 4 (by kernel_check_true)

private theorem tile228 : Holds test 228 232 :=
  @tile test 228 4 (by kernel_check_true)

private theorem tile232 : Holds test 232 236 :=
  @tile test 232 4 (by kernel_check_true)

private theorem tile236 : Holds test 236 240 :=
  @tile test 236 4 (by kernel_check_true)

private theorem tile240 : Holds test 240 244 :=
  @tile test 240 4 (by kernel_check_true)

private theorem tile244 : Holds test 244 248 :=
  @tile test 244 4 (by kernel_check_true)

private theorem tile248 : Holds test 248 252 :=
  @tile test 248 4 (by kernel_check_true)

private theorem tile252 : Holds test 252 256 :=
  @tile test 252 4 (by kernel_check_true)

theorem rows0 : Holds test 0 256 :=
  (join (join (join (join (join (join tile0 tile1) (join tile2 tile3)) (join (join tile4 tile5) (join tile6 (join tile7 tile8)))) (join (join (join tile9 tile10) (join tile11 (join tile12 tile16))) (join (join tile20 tile24) (join tile28 (join tile32 tile36))))) (join (join (join (join tile40 tile44) (join tile48 tile52)) (join (join tile56 tile60) (join tile64 (join tile68 tile72)))) (join (join (join tile76 tile80) (join tile84 (join tile88 tile92))) (join (join tile96 tile100) (join tile104 (join tile108 tile112)))))) (join (join (join (join (join tile116 tile120) (join tile124 tile125)) (join (join tile126 tile127) (join tile128 (join tile132 tile136)))) (join (join (join tile140 tile144) (join tile148 (join tile152 tile156))) (join (join tile160 tile164) (join tile168 (join tile172 tile176))))) (join (join (join (join tile180 tile184) (join tile188 tile192)) (join (join tile196 tile200) (join tile204 (join tile208 tile212)))) (join (join (join tile216 tile220) (join tile224 (join tile228 tile232))) (join (join tile236 tile240) (join tile244 (join tile248 tile252)))))))

end Levine.RankThreeLowModel
