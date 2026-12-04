import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile8192 : Holds moveTest 8192 8224 :=
  @tile moveTest 8192 32 (by kernel_check_true)

private theorem tile8224 : Holds moveTest 8224 8256 :=
  @tile moveTest 8224 32 (by kernel_check_true)

private theorem tile8256 : Holds moveTest 8256 8288 :=
  @tile moveTest 8256 32 (by kernel_check_true)

private theorem tile8288 : Holds moveTest 8288 8320 :=
  @tile moveTest 8288 32 (by kernel_check_true)

private theorem tile8320 : Holds moveTest 8320 8352 :=
  @tile moveTest 8320 32 (by kernel_check_true)

private theorem tile8352 : Holds moveTest 8352 8384 :=
  @tile moveTest 8352 32 (by kernel_check_true)

private theorem tile8384 : Holds moveTest 8384 8416 :=
  @tile moveTest 8384 32 (by kernel_check_true)

private theorem tile8416 : Holds moveTest 8416 8448 :=
  @tile moveTest 8416 32 (by kernel_check_true)

private theorem tile8448 : Holds moveTest 8448 8480 :=
  @tile moveTest 8448 32 (by kernel_check_true)

private theorem tile8480 : Holds moveTest 8480 8512 :=
  @tile moveTest 8480 32 (by kernel_check_true)

private theorem tile8512 : Holds moveTest 8512 8544 :=
  @tile moveTest 8512 32 (by kernel_check_true)

private theorem tile8544 : Holds moveTest 8544 8576 :=
  @tile moveTest 8544 32 (by kernel_check_true)

private theorem tile8576 : Holds moveTest 8576 8608 :=
  @tile moveTest 8576 32 (by kernel_check_true)

private theorem tile8608 : Holds moveTest 8608 8640 :=
  @tile moveTest 8608 32 (by kernel_check_true)

private theorem tile8640 : Holds moveTest 8640 8672 :=
  @tile moveTest 8640 32 (by kernel_check_true)

private theorem tile8672 : Holds moveTest 8672 8704 :=
  @tile moveTest 8672 32 (by kernel_check_true)

private theorem tile8704 : Holds moveTest 8704 8736 :=
  @tile moveTest 8704 32 (by kernel_check_true)

private theorem tile8736 : Holds moveTest 8736 8768 :=
  @tile moveTest 8736 32 (by kernel_check_true)

private theorem tile8768 : Holds moveTest 8768 8800 :=
  @tile moveTest 8768 32 (by kernel_check_true)

private theorem tile8800 : Holds moveTest 8800 8832 :=
  @tile moveTest 8800 32 (by kernel_check_true)

private theorem tile8832 : Holds moveTest 8832 8864 :=
  @tile moveTest 8832 32 (by kernel_check_true)

private theorem tile8864 : Holds moveTest 8864 8896 :=
  @tile moveTest 8864 32 (by kernel_check_true)

private theorem tile8896 : Holds moveTest 8896 8928 :=
  @tile moveTest 8896 32 (by kernel_check_true)

private theorem tile8928 : Holds moveTest 8928 8960 :=
  @tile moveTest 8928 32 (by kernel_check_true)

private theorem tile8960 : Holds moveTest 8960 8992 :=
  @tile moveTest 8960 32 (by kernel_check_true)

private theorem tile8992 : Holds moveTest 8992 9024 :=
  @tile moveTest 8992 32 (by kernel_check_true)

private theorem tile9024 : Holds moveTest 9024 9056 :=
  @tile moveTest 9024 32 (by kernel_check_true)

private theorem tile9056 : Holds moveTest 9056 9088 :=
  @tile moveTest 9056 32 (by kernel_check_true)

private theorem tile9088 : Holds moveTest 9088 9120 :=
  @tile moveTest 9088 32 (by kernel_check_true)

private theorem tile9120 : Holds moveTest 9120 9152 :=
  @tile moveTest 9120 32 (by kernel_check_true)

private theorem tile9152 : Holds moveTest 9152 9184 :=
  @tile moveTest 9152 32 (by kernel_check_true)

private theorem tile9184 : Holds moveTest 9184 9216 :=
  @tile moveTest 9184 32 (by kernel_check_true)

private theorem tile9216 : Holds moveTest 9216 9248 :=
  @tile moveTest 9216 32 (by kernel_check_true)

private theorem tile9248 : Holds moveTest 9248 9280 :=
  @tile moveTest 9248 32 (by kernel_check_true)

private theorem tile9280 : Holds moveTest 9280 9312 :=
  @tile moveTest 9280 32 (by kernel_check_true)

private theorem tile9312 : Holds moveTest 9312 9344 :=
  @tile moveTest 9312 32 (by kernel_check_true)

private theorem tile9344 : Holds moveTest 9344 9376 :=
  @tile moveTest 9344 32 (by kernel_check_true)

private theorem tile9376 : Holds moveTest 9376 9408 :=
  @tile moveTest 9376 32 (by kernel_check_true)

private theorem tile9408 : Holds moveTest 9408 9440 :=
  @tile moveTest 9408 32 (by kernel_check_true)

private theorem tile9440 : Holds moveTest 9440 9472 :=
  @tile moveTest 9440 32 (by kernel_check_true)

private theorem tile9472 : Holds moveTest 9472 9504 :=
  @tile moveTest 9472 32 (by kernel_check_true)

private theorem tile9504 : Holds moveTest 9504 9536 :=
  @tile moveTest 9504 32 (by kernel_check_true)

private theorem tile9536 : Holds moveTest 9536 9568 :=
  @tile moveTest 9536 32 (by kernel_check_true)

private theorem tile9568 : Holds moveTest 9568 9600 :=
  @tile moveTest 9568 32 (by kernel_check_true)

private theorem tile9600 : Holds moveTest 9600 9632 :=
  @tile moveTest 9600 32 (by kernel_check_true)

private theorem tile9632 : Holds moveTest 9632 9664 :=
  @tile moveTest 9632 32 (by kernel_check_true)

private theorem tile9664 : Holds moveTest 9664 9696 :=
  @tile moveTest 9664 32 (by kernel_check_true)

private theorem tile9696 : Holds moveTest 9696 9728 :=
  @tile moveTest 9696 32 (by kernel_check_true)

private theorem tile9728 : Holds moveTest 9728 9760 :=
  @tile moveTest 9728 32 (by kernel_check_true)

private theorem tile9760 : Holds moveTest 9760 9792 :=
  @tile moveTest 9760 32 (by kernel_check_true)

private theorem tile9792 : Holds moveTest 9792 9824 :=
  @tile moveTest 9792 32 (by kernel_check_true)

private theorem tile9824 : Holds moveTest 9824 9856 :=
  @tile moveTest 9824 32 (by kernel_check_true)

private theorem tile9856 : Holds moveTest 9856 9888 :=
  @tile moveTest 9856 32 (by kernel_check_true)

private theorem tile9888 : Holds moveTest 9888 9920 :=
  @tile moveTest 9888 32 (by kernel_check_true)

private theorem tile9920 : Holds moveTest 9920 9952 :=
  @tile moveTest 9920 32 (by kernel_check_true)

private theorem tile9952 : Holds moveTest 9952 9984 :=
  @tile moveTest 9952 32 (by kernel_check_true)

private theorem tile9984 : Holds moveTest 9984 10016 :=
  @tile moveTest 9984 32 (by kernel_check_true)

private theorem tile10016 : Holds moveTest 10016 10048 :=
  @tile moveTest 10016 32 (by kernel_check_true)

private theorem tile10048 : Holds moveTest 10048 10080 :=
  @tile moveTest 10048 32 (by kernel_check_true)

private theorem tile10080 : Holds moveTest 10080 10112 :=
  @tile moveTest 10080 32 (by kernel_check_true)

private theorem tile10112 : Holds moveTest 10112 10144 :=
  @tile moveTest 10112 32 (by kernel_check_true)

private theorem tile10144 : Holds moveTest 10144 10176 :=
  @tile moveTest 10144 32 (by kernel_check_true)

private theorem tile10176 : Holds moveTest 10176 10208 :=
  @tile moveTest 10176 32 (by kernel_check_true)

private theorem tile10208 : Holds moveTest 10208 10240 :=
  @tile moveTest 10208 32 (by kernel_check_true)

theorem rows8192 : Holds moveTest 8192 10240 :=
  (join (join (join (join (join (join tile8192 tile8224) (join tile8256 tile8288)) (join (join tile8320 tile8352) (join tile8384 tile8416))) (join (join (join tile8448 tile8480) (join tile8512 tile8544)) (join (join tile8576 tile8608) (join tile8640 tile8672)))) (join (join (join (join tile8704 tile8736) (join tile8768 tile8800)) (join (join tile8832 tile8864) (join tile8896 tile8928))) (join (join (join tile8960 tile8992) (join tile9024 tile9056)) (join (join tile9088 tile9120) (join tile9152 tile9184))))) (join (join (join (join (join tile9216 tile9248) (join tile9280 tile9312)) (join (join tile9344 tile9376) (join tile9408 tile9440))) (join (join (join tile9472 tile9504) (join tile9536 tile9568)) (join (join tile9600 tile9632) (join tile9664 tile9696)))) (join (join (join (join tile9728 tile9760) (join tile9792 tile9824)) (join (join tile9856 tile9888) (join tile9920 tile9952))) (join (join (join tile9984 tile10016) (join tile10048 tile10080)) (join (join tile10112 tile10144) (join tile10176 tile10208))))))

end Levine.RankThreeLowData
