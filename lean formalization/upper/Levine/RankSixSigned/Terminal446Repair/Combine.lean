import Levine.RankSixSigned.Terminal446Repair.Price00
import Levine.RankSixSigned.Terminal446Repair.Price01
import Levine.RankSixSigned.Terminal446Repair.Price02
import Levine.RankSixSigned.Terminal446Repair.Price03
import Levine.RankSixSigned.Terminal446Repair.Price04
import Levine.RankSixSigned.Terminal446Repair.Price05
import Levine.RankSixSigned.Terminal446Repair.Price06
import Levine.RankSixSigned.Terminal446Repair.Price07
import Levine.RankSixSigned.Terminal446Repair.Price08
import Levine.RankSixSigned.Terminal446Repair.Price09
import Levine.RankSixSigned.Terminal446Repair.Price10
import Levine.RankSixSigned.Terminal446Repair.Price11
import Levine.RankSixSigned.Terminal446Repair.Price12
import Levine.RankSixSigned.Terminal446Repair.Price13
import Levine.RankSixSigned.Terminal446Repair.Price14
import Levine.RankSixSigned.Terminal446Repair.Price15
import Levine.RankSixSigned.Terminal446Repair.Price16
import Levine.RankSixSigned.Terminal446Repair.Price17
import Levine.RankSixSigned.Terminal446Repair.Price18
import Levine.RankSixSigned.Terminal446Repair.Price19
import Levine.RankSixSigned.Terminal446Repair.Price20
import Levine.RankSixSigned.Terminal446Repair.Price21
import Levine.RankSixSigned.Terminal446Repair.Price22
import Levine.RankSixSigned.Terminal446Repair.Price23
import Levine.RankSixSigned.Terminal446Repair.Price24
import Levine.RankSixSigned.Terminal446Repair.Price25
import Levine.RankSixSigned.Terminal446Repair.Price26
import Levine.RankSixSigned.Terminal446Repair.Price27
import Levine.RankSixSigned.Terminal446Repair.Price28
import Levine.RankSixSigned.Terminal446Repair.Price29
import Levine.RankSixSigned.Terminal446Repair.Price30
import Levine.RankSixSigned.Terminal446Repair.Price31
import Levine.RankSixSigned.Terminal446Repair.Pre
import Levine.RankSixSigned.Terminal446Repair.Shape

namespace Levine.RankSixSigned.Terminal446Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def allRows : List (ℕ × ℕ) := (((((rows00 ++ rows01) ++ (rows02 ++ rows03)) ++ ((rows04 ++ rows05) ++ (rows06 ++ rows07))) ++ (((rows08 ++ rows09) ++ (rows10 ++ rows11)) ++ ((rows12 ++ rows13) ++ (rows14 ++ rows15)))) ++ ((((rows16 ++ rows17) ++ (rows18 ++ rows19)) ++ ((rows20 ++ rows21) ++ (rows22 ++ rows23))) ++ (((rows24 ++ rows25) ++ (rows26 ++ rows27)) ++ ((rows28 ++ rows29) ++ (rows30 ++ rows31)))))
def allPlanes : Planes := (GradientPacked.plus (GradientPacked.plus (GradientPacked.plus (GradientPacked.plus (GradientPacked.plus planes00 planes01) (GradientPacked.plus planes02 planes03)) (GradientPacked.plus (GradientPacked.plus planes04 planes05) (GradientPacked.plus planes06 planes07))) (GradientPacked.plus (GradientPacked.plus (GradientPacked.plus planes08 planes09) (GradientPacked.plus planes10 planes11)) (GradientPacked.plus (GradientPacked.plus planes12 planes13) (GradientPacked.plus planes14 planes15)))) (GradientPacked.plus (GradientPacked.plus (GradientPacked.plus (GradientPacked.plus planes16 planes17) (GradientPacked.plus planes18 planes19)) (GradientPacked.plus (GradientPacked.plus planes20 planes21) (GradientPacked.plus planes22 planes23))) (GradientPacked.plus (GradientPacked.plus (GradientPacked.plus planes24 planes25) (GradientPacked.plus planes26 planes27)) (GradientPacked.plus (GradientPacked.plus planes28 planes29) (GradientPacked.plus planes30 planes31)))))
theorem partition_ok : (half input.asRow == allRows) = true := by kernel_check_true
theorem exactPrice : ∀ z : Code, value (pairChunk input.layout bank allRows) z = value allPlanes z :=
  (append_values (append_values (append_values (append_values (append_values (pointwise_of_eq price_ok00) (pointwise_of_eq price_ok01)) (append_values (pointwise_of_eq price_ok02) (pointwise_of_eq price_ok03))) (append_values (append_values (pointwise_of_eq price_ok04) (pointwise_of_eq price_ok05)) (append_values (pointwise_of_eq price_ok06) (pointwise_of_eq price_ok07)))) (append_values (append_values (append_values (pointwise_of_eq price_ok08) (pointwise_of_eq price_ok09)) (append_values (pointwise_of_eq price_ok10) (pointwise_of_eq price_ok11))) (append_values (append_values (pointwise_of_eq price_ok12) (pointwise_of_eq price_ok13)) (append_values (pointwise_of_eq price_ok14) (pointwise_of_eq price_ok15))))) (append_values (append_values (append_values (append_values (pointwise_of_eq price_ok16) (pointwise_of_eq price_ok17)) (append_values (pointwise_of_eq price_ok18) (pointwise_of_eq price_ok19))) (append_values (append_values (pointwise_of_eq price_ok20) (pointwise_of_eq price_ok21)) (append_values (pointwise_of_eq price_ok22) (pointwise_of_eq price_ok23)))) (append_values (append_values (append_values (pointwise_of_eq price_ok24) (pointwise_of_eq price_ok25)) (append_values (pointwise_of_eq price_ok26) (pointwise_of_eq price_ok27))) (append_values (append_values (pointwise_of_eq price_ok28) (pointwise_of_eq price_ok29)) (append_values (pointwise_of_eq price_ok30) (pointwise_of_eq price_ok31))))))
theorem paid_ok :
    (((below allPlanes (6*2^input.layout.count+1) ||| input.asRow.exception) &&& nativeMask) == nativeMask) = true := by
  kernel_check_true
theorem checked : (LowUnsigned.shapeOK input.layout input.stars &&
    SignedStarTerminal.paired input.asRow bank) = true :=
  Bool.and_eq_true_iff.mpr ⟨shape_ok, paired_of_chunks input.asRow bank pre_ok partition_ok exactPrice paid_ok⟩

end Levine.RankSixSigned.Terminal446Repair
