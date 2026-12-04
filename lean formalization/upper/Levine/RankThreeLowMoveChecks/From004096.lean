import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile4096 : Holds moveTest 4096 4128 :=
  @tile moveTest 4096 32 (by kernel_check_true)

private theorem tile4128 : Holds moveTest 4128 4160 :=
  @tile moveTest 4128 32 (by kernel_check_true)

private theorem tile4160 : Holds moveTest 4160 4192 :=
  @tile moveTest 4160 32 (by kernel_check_true)

private theorem tile4192 : Holds moveTest 4192 4224 :=
  @tile moveTest 4192 32 (by kernel_check_true)

private theorem tile4224 : Holds moveTest 4224 4256 :=
  @tile moveTest 4224 32 (by kernel_check_true)

private theorem tile4256 : Holds moveTest 4256 4288 :=
  @tile moveTest 4256 32 (by kernel_check_true)

private theorem tile4288 : Holds moveTest 4288 4320 :=
  @tile moveTest 4288 32 (by kernel_check_true)

private theorem tile4320 : Holds moveTest 4320 4352 :=
  @tile moveTest 4320 32 (by kernel_check_true)

private theorem tile4352 : Holds moveTest 4352 4384 :=
  @tile moveTest 4352 32 (by kernel_check_true)

private theorem tile4384 : Holds moveTest 4384 4416 :=
  @tile moveTest 4384 32 (by kernel_check_true)

private theorem tile4416 : Holds moveTest 4416 4448 :=
  @tile moveTest 4416 32 (by kernel_check_true)

private theorem tile4448 : Holds moveTest 4448 4480 :=
  @tile moveTest 4448 32 (by kernel_check_true)

private theorem tile4480 : Holds moveTest 4480 4512 :=
  @tile moveTest 4480 32 (by kernel_check_true)

private theorem tile4512 : Holds moveTest 4512 4544 :=
  @tile moveTest 4512 32 (by kernel_check_true)

private theorem tile4544 : Holds moveTest 4544 4576 :=
  @tile moveTest 4544 32 (by kernel_check_true)

private theorem tile4576 : Holds moveTest 4576 4608 :=
  @tile moveTest 4576 32 (by kernel_check_true)

private theorem tile4608 : Holds moveTest 4608 4640 :=
  @tile moveTest 4608 32 (by kernel_check_true)

private theorem tile4640 : Holds moveTest 4640 4672 :=
  @tile moveTest 4640 32 (by kernel_check_true)

private theorem tile4672 : Holds moveTest 4672 4704 :=
  @tile moveTest 4672 32 (by kernel_check_true)

private theorem tile4704 : Holds moveTest 4704 4736 :=
  @tile moveTest 4704 32 (by kernel_check_true)

private theorem tile4736 : Holds moveTest 4736 4768 :=
  @tile moveTest 4736 32 (by kernel_check_true)

private theorem tile4768 : Holds moveTest 4768 4800 :=
  @tile moveTest 4768 32 (by kernel_check_true)

private theorem tile4800 : Holds moveTest 4800 4832 :=
  @tile moveTest 4800 32 (by kernel_check_true)

private theorem tile4832 : Holds moveTest 4832 4864 :=
  @tile moveTest 4832 32 (by kernel_check_true)

private theorem tile4864 : Holds moveTest 4864 4896 :=
  @tile moveTest 4864 32 (by kernel_check_true)

private theorem tile4896 : Holds moveTest 4896 4928 :=
  @tile moveTest 4896 32 (by kernel_check_true)

private theorem tile4928 : Holds moveTest 4928 4960 :=
  @tile moveTest 4928 32 (by kernel_check_true)

private theorem tile4960 : Holds moveTest 4960 4992 :=
  @tile moveTest 4960 32 (by kernel_check_true)

private theorem tile4992 : Holds moveTest 4992 5024 :=
  @tile moveTest 4992 32 (by kernel_check_true)

private theorem tile5024 : Holds moveTest 5024 5056 :=
  @tile moveTest 5024 32 (by kernel_check_true)

private theorem tile5056 : Holds moveTest 5056 5088 :=
  @tile moveTest 5056 32 (by kernel_check_true)

private theorem tile5088 : Holds moveTest 5088 5120 :=
  @tile moveTest 5088 32 (by kernel_check_true)

private theorem tile5120 : Holds moveTest 5120 5152 :=
  @tile moveTest 5120 32 (by kernel_check_true)

private theorem tile5152 : Holds moveTest 5152 5184 :=
  @tile moveTest 5152 32 (by kernel_check_true)

private theorem tile5184 : Holds moveTest 5184 5216 :=
  @tile moveTest 5184 32 (by kernel_check_true)

private theorem tile5216 : Holds moveTest 5216 5248 :=
  @tile moveTest 5216 32 (by kernel_check_true)

private theorem tile5248 : Holds moveTest 5248 5280 :=
  @tile moveTest 5248 32 (by kernel_check_true)

private theorem tile5280 : Holds moveTest 5280 5312 :=
  @tile moveTest 5280 32 (by kernel_check_true)

private theorem tile5312 : Holds moveTest 5312 5344 :=
  @tile moveTest 5312 32 (by kernel_check_true)

private theorem tile5344 : Holds moveTest 5344 5376 :=
  @tile moveTest 5344 32 (by kernel_check_true)

private theorem tile5376 : Holds moveTest 5376 5408 :=
  @tile moveTest 5376 32 (by kernel_check_true)

private theorem tile5408 : Holds moveTest 5408 5440 :=
  @tile moveTest 5408 32 (by kernel_check_true)

private theorem tile5440 : Holds moveTest 5440 5472 :=
  @tile moveTest 5440 32 (by kernel_check_true)

private theorem tile5472 : Holds moveTest 5472 5504 :=
  @tile moveTest 5472 32 (by kernel_check_true)

private theorem tile5504 : Holds moveTest 5504 5536 :=
  @tile moveTest 5504 32 (by kernel_check_true)

private theorem tile5536 : Holds moveTest 5536 5568 :=
  @tile moveTest 5536 32 (by kernel_check_true)

private theorem tile5568 : Holds moveTest 5568 5600 :=
  @tile moveTest 5568 32 (by kernel_check_true)

private theorem tile5600 : Holds moveTest 5600 5632 :=
  @tile moveTest 5600 32 (by kernel_check_true)

private theorem tile5632 : Holds moveTest 5632 5664 :=
  @tile moveTest 5632 32 (by kernel_check_true)

private theorem tile5664 : Holds moveTest 5664 5696 :=
  @tile moveTest 5664 32 (by kernel_check_true)

private theorem tile5696 : Holds moveTest 5696 5728 :=
  @tile moveTest 5696 32 (by kernel_check_true)

private theorem tile5728 : Holds moveTest 5728 5760 :=
  @tile moveTest 5728 32 (by kernel_check_true)

private theorem tile5760 : Holds moveTest 5760 5792 :=
  @tile moveTest 5760 32 (by kernel_check_true)

private theorem tile5792 : Holds moveTest 5792 5824 :=
  @tile moveTest 5792 32 (by kernel_check_true)

private theorem tile5824 : Holds moveTest 5824 5856 :=
  @tile moveTest 5824 32 (by kernel_check_true)

private theorem tile5856 : Holds moveTest 5856 5888 :=
  @tile moveTest 5856 32 (by kernel_check_true)

private theorem tile5888 : Holds moveTest 5888 5920 :=
  @tile moveTest 5888 32 (by kernel_check_true)

private theorem tile5920 : Holds moveTest 5920 5952 :=
  @tile moveTest 5920 32 (by kernel_check_true)

private theorem tile5952 : Holds moveTest 5952 5984 :=
  @tile moveTest 5952 32 (by kernel_check_true)

private theorem tile5984 : Holds moveTest 5984 6016 :=
  @tile moveTest 5984 32 (by kernel_check_true)

private theorem tile6016 : Holds moveTest 6016 6048 :=
  @tile moveTest 6016 32 (by kernel_check_true)

private theorem tile6048 : Holds moveTest 6048 6080 :=
  @tile moveTest 6048 32 (by kernel_check_true)

private theorem tile6080 : Holds moveTest 6080 6112 :=
  @tile moveTest 6080 32 (by kernel_check_true)

private theorem tile6112 : Holds moveTest 6112 6144 :=
  @tile moveTest 6112 32 (by kernel_check_true)

theorem rows4096 : Holds moveTest 4096 6144 :=
  (join (join (join (join (join (join tile4096 tile4128) (join tile4160 tile4192)) (join (join tile4224 tile4256) (join tile4288 tile4320))) (join (join (join tile4352 tile4384) (join tile4416 tile4448)) (join (join tile4480 tile4512) (join tile4544 tile4576)))) (join (join (join (join tile4608 tile4640) (join tile4672 tile4704)) (join (join tile4736 tile4768) (join tile4800 tile4832))) (join (join (join tile4864 tile4896) (join tile4928 tile4960)) (join (join tile4992 tile5024) (join tile5056 tile5088))))) (join (join (join (join (join tile5120 tile5152) (join tile5184 tile5216)) (join (join tile5248 tile5280) (join tile5312 tile5344))) (join (join (join tile5376 tile5408) (join tile5440 tile5472)) (join (join tile5504 tile5536) (join tile5568 tile5600)))) (join (join (join (join tile5632 tile5664) (join tile5696 tile5728)) (join (join tile5760 tile5792) (join tile5824 tile5856))) (join (join (join tile5888 tile5920) (join tile5952 tile5984)) (join (join tile6016 tile6048) (join tile6080 tile6112))))))

end Levine.RankThreeLowData
