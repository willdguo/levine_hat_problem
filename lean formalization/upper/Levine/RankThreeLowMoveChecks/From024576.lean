import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile24576 : Holds moveTest 24576 24608 :=
  @tile moveTest 24576 32 (by kernel_check_true)

private theorem tile24608 : Holds moveTest 24608 24640 :=
  @tile moveTest 24608 32 (by kernel_check_true)

private theorem tile24640 : Holds moveTest 24640 24672 :=
  @tile moveTest 24640 32 (by kernel_check_true)

private theorem tile24672 : Holds moveTest 24672 24704 :=
  @tile moveTest 24672 32 (by kernel_check_true)

private theorem tile24704 : Holds moveTest 24704 24736 :=
  @tile moveTest 24704 32 (by kernel_check_true)

private theorem tile24736 : Holds moveTest 24736 24768 :=
  @tile moveTest 24736 32 (by kernel_check_true)

private theorem tile24768 : Holds moveTest 24768 24800 :=
  @tile moveTest 24768 32 (by kernel_check_true)

private theorem tile24800 : Holds moveTest 24800 24832 :=
  @tile moveTest 24800 32 (by kernel_check_true)

private theorem tile24832 : Holds moveTest 24832 24864 :=
  @tile moveTest 24832 32 (by kernel_check_true)

private theorem tile24864 : Holds moveTest 24864 24896 :=
  @tile moveTest 24864 32 (by kernel_check_true)

private theorem tile24896 : Holds moveTest 24896 24928 :=
  @tile moveTest 24896 32 (by kernel_check_true)

private theorem tile24928 : Holds moveTest 24928 24960 :=
  @tile moveTest 24928 32 (by kernel_check_true)

private theorem tile24960 : Holds moveTest 24960 24992 :=
  @tile moveTest 24960 32 (by kernel_check_true)

private theorem tile24992 : Holds moveTest 24992 25024 :=
  @tile moveTest 24992 32 (by kernel_check_true)

private theorem tile25024 : Holds moveTest 25024 25056 :=
  @tile moveTest 25024 32 (by kernel_check_true)

private theorem tile25056 : Holds moveTest 25056 25088 :=
  @tile moveTest 25056 32 (by kernel_check_true)

private theorem tile25088 : Holds moveTest 25088 25120 :=
  @tile moveTest 25088 32 (by kernel_check_true)

private theorem tile25120 : Holds moveTest 25120 25152 :=
  @tile moveTest 25120 32 (by kernel_check_true)

private theorem tile25152 : Holds moveTest 25152 25184 :=
  @tile moveTest 25152 32 (by kernel_check_true)

private theorem tile25184 : Holds moveTest 25184 25216 :=
  @tile moveTest 25184 32 (by kernel_check_true)

private theorem tile25216 : Holds moveTest 25216 25248 :=
  @tile moveTest 25216 32 (by kernel_check_true)

private theorem tile25248 : Holds moveTest 25248 25280 :=
  @tile moveTest 25248 32 (by kernel_check_true)

private theorem tile25280 : Holds moveTest 25280 25312 :=
  @tile moveTest 25280 32 (by kernel_check_true)

private theorem tile25312 : Holds moveTest 25312 25344 :=
  @tile moveTest 25312 32 (by kernel_check_true)

private theorem tile25344 : Holds moveTest 25344 25376 :=
  @tile moveTest 25344 32 (by kernel_check_true)

private theorem tile25376 : Holds moveTest 25376 25408 :=
  @tile moveTest 25376 32 (by kernel_check_true)

private theorem tile25408 : Holds moveTest 25408 25440 :=
  @tile moveTest 25408 32 (by kernel_check_true)

private theorem tile25440 : Holds moveTest 25440 25472 :=
  @tile moveTest 25440 32 (by kernel_check_true)

private theorem tile25472 : Holds moveTest 25472 25504 :=
  @tile moveTest 25472 32 (by kernel_check_true)

private theorem tile25504 : Holds moveTest 25504 25536 :=
  @tile moveTest 25504 32 (by kernel_check_true)

private theorem tile25536 : Holds moveTest 25536 25568 :=
  @tile moveTest 25536 32 (by kernel_check_true)

private theorem tile25568 : Holds moveTest 25568 25600 :=
  @tile moveTest 25568 32 (by kernel_check_true)

private theorem tile25600 : Holds moveTest 25600 25632 :=
  @tile moveTest 25600 32 (by kernel_check_true)

private theorem tile25632 : Holds moveTest 25632 25664 :=
  @tile moveTest 25632 32 (by kernel_check_true)

private theorem tile25664 : Holds moveTest 25664 25696 :=
  @tile moveTest 25664 32 (by kernel_check_true)

private theorem tile25696 : Holds moveTest 25696 25728 :=
  @tile moveTest 25696 32 (by kernel_check_true)

private theorem tile25728 : Holds moveTest 25728 25760 :=
  @tile moveTest 25728 32 (by kernel_check_true)

private theorem tile25760 : Holds moveTest 25760 25792 :=
  @tile moveTest 25760 32 (by kernel_check_true)

private theorem tile25792 : Holds moveTest 25792 25824 :=
  @tile moveTest 25792 32 (by kernel_check_true)

private theorem tile25824 : Holds moveTest 25824 25856 :=
  @tile moveTest 25824 32 (by kernel_check_true)

private theorem tile25856 : Holds moveTest 25856 25888 :=
  @tile moveTest 25856 32 (by kernel_check_true)

private theorem tile25888 : Holds moveTest 25888 25920 :=
  @tile moveTest 25888 32 (by kernel_check_true)

private theorem tile25920 : Holds moveTest 25920 25952 :=
  @tile moveTest 25920 32 (by kernel_check_true)

private theorem tile25952 : Holds moveTest 25952 25984 :=
  @tile moveTest 25952 32 (by kernel_check_true)

private theorem tile25984 : Holds moveTest 25984 26016 :=
  @tile moveTest 25984 32 (by kernel_check_true)

private theorem tile26016 : Holds moveTest 26016 26048 :=
  @tile moveTest 26016 32 (by kernel_check_true)

private theorem tile26048 : Holds moveTest 26048 26080 :=
  @tile moveTest 26048 32 (by kernel_check_true)

private theorem tile26080 : Holds moveTest 26080 26112 :=
  @tile moveTest 26080 32 (by kernel_check_true)

private theorem tile26112 : Holds moveTest 26112 26144 :=
  @tile moveTest 26112 32 (by kernel_check_true)

private theorem tile26144 : Holds moveTest 26144 26176 :=
  @tile moveTest 26144 32 (by kernel_check_true)

private theorem tile26176 : Holds moveTest 26176 26208 :=
  @tile moveTest 26176 32 (by kernel_check_true)

private theorem tile26208 : Holds moveTest 26208 26240 :=
  @tile moveTest 26208 32 (by kernel_check_true)

private theorem tile26240 : Holds moveTest 26240 26272 :=
  @tile moveTest 26240 32 (by kernel_check_true)

private theorem tile26272 : Holds moveTest 26272 26304 :=
  @tile moveTest 26272 32 (by kernel_check_true)

private theorem tile26304 : Holds moveTest 26304 26336 :=
  @tile moveTest 26304 32 (by kernel_check_true)

private theorem tile26336 : Holds moveTest 26336 26368 :=
  @tile moveTest 26336 32 (by kernel_check_true)

private theorem tile26368 : Holds moveTest 26368 26400 :=
  @tile moveTest 26368 32 (by kernel_check_true)

private theorem tile26400 : Holds moveTest 26400 26432 :=
  @tile moveTest 26400 32 (by kernel_check_true)

private theorem tile26432 : Holds moveTest 26432 26464 :=
  @tile moveTest 26432 32 (by kernel_check_true)

private theorem tile26464 : Holds moveTest 26464 26496 :=
  @tile moveTest 26464 32 (by kernel_check_true)

private theorem tile26496 : Holds moveTest 26496 26528 :=
  @tile moveTest 26496 32 (by kernel_check_true)

private theorem tile26528 : Holds moveTest 26528 26560 :=
  @tile moveTest 26528 32 (by kernel_check_true)

private theorem tile26560 : Holds moveTest 26560 26592 :=
  @tile moveTest 26560 32 (by kernel_check_true)

private theorem tile26592 : Holds moveTest 26592 26624 :=
  @tile moveTest 26592 32 (by kernel_check_true)

theorem rows24576 : Holds moveTest 24576 26624 :=
  (join (join (join (join (join (join tile24576 tile24608) (join tile24640 tile24672)) (join (join tile24704 tile24736) (join tile24768 tile24800))) (join (join (join tile24832 tile24864) (join tile24896 tile24928)) (join (join tile24960 tile24992) (join tile25024 tile25056)))) (join (join (join (join tile25088 tile25120) (join tile25152 tile25184)) (join (join tile25216 tile25248) (join tile25280 tile25312))) (join (join (join tile25344 tile25376) (join tile25408 tile25440)) (join (join tile25472 tile25504) (join tile25536 tile25568))))) (join (join (join (join (join tile25600 tile25632) (join tile25664 tile25696)) (join (join tile25728 tile25760) (join tile25792 tile25824))) (join (join (join tile25856 tile25888) (join tile25920 tile25952)) (join (join tile25984 tile26016) (join tile26048 tile26080)))) (join (join (join (join tile26112 tile26144) (join tile26176 tile26208)) (join (join tile26240 tile26272) (join tile26304 tile26336))) (join (join (join tile26368 tile26400) (join tile26432 tile26464)) (join (join tile26496 tile26528) (join tile26560 tile26592))))))

end Levine.RankThreeLowData
