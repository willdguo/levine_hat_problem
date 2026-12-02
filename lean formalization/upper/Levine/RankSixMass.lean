import Levine.PhysicalLeaderMass
import Levine.Quotient.CensusBoolean

/-! The set below designates 135 of the 648 rank-six rows. The kernel
checks the distance sum from the six actual basis words of each
designated row. A sum of at least 222 excludes a physical high graph. -/

namespace Levine.RankSixMass

open Anchor CutSpace QuotientBridge SpaceCensus PhysicalLeaderMass
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768
set_option exponentiation.threshold 4096

def heavy (k : ℕ) := (0xa7e5018000002000008ce8e8004b85ca400ea3f0232907c0000000008000000c61081443202102a2f3f00020ab001a40000000052221070452004340191044180000000a8000021001d0010100050000:ℕ).testBit k

private def test (k : ℕ) := !heavy k || decide (222≤Packed.value (Packed.costPlanes (Archive.basis 6 k)) 0)

theorem count : ((List.range 648).filter heavy).length=135 := by decide +kernel

private theorem rows0 : Holds test 0 24 := @tile test 0 24 (by kernel_check_true)
private theorem rows24 : Holds test 24 48 := @tile test 24 24 (by kernel_check_true)
private theorem rows48 : Holds test 48 72 := @tile test 48 24 (by kernel_check_true)
private theorem rows72 : Holds test 72 96 := @tile test 72 24 (by kernel_check_true)
private theorem rows96 : Holds test 96 120 := @tile test 96 24 (by kernel_check_true)
private theorem rows120 : Holds test 120 144 := @tile test 120 24 (by kernel_check_true)
private theorem rows144 : Holds test 144 168 := @tile test 144 24 (by kernel_check_true)
private theorem rows168 : Holds test 168 192 := @tile test 168 24 (by kernel_check_true)
private theorem rows192 : Holds test 192 216 := @tile test 192 24 (by kernel_check_true)
private theorem rows216 : Holds test 216 240 := @tile test 216 24 (by kernel_check_true)
private theorem rows240 : Holds test 240 264 := @tile test 240 24 (by kernel_check_true)
private theorem rows264 : Holds test 264 288 := @tile test 264 24 (by kernel_check_true)
private theorem rows288 : Holds test 288 312 := @tile test 288 24 (by kernel_check_true)
private theorem rows312 : Holds test 312 336 := @tile test 312 24 (by kernel_check_true)
private theorem rows336 : Holds test 336 360 := @tile test 336 24 (by kernel_check_true)
private theorem rows360 : Holds test 360 384 := @tile test 360 24 (by kernel_check_true)
private theorem rows384 : Holds test 384 408 := @tile test 384 24 (by kernel_check_true)
private theorem rows408 : Holds test 408 432 := @tile test 408 24 (by kernel_check_true)
private theorem rows432 : Holds test 432 456 := @tile test 432 24 (by kernel_check_true)
private theorem rows456 : Holds test 456 480 := @tile test 456 24 (by kernel_check_true)
private theorem rows480 : Holds test 480 504 := @tile test 480 24 (by kernel_check_true)
private theorem rows504 : Holds test 504 528 := @tile test 504 24 (by kernel_check_true)
private theorem rows528 : Holds test 528 552 := @tile test 528 24 (by kernel_check_true)
private theorem rows552 : Holds test 552 576 := @tile test 552 24 (by kernel_check_true)
private theorem rows576 : Holds test 576 600 := @tile test 576 24 (by kernel_check_true)
private theorem rows600 : Holds test 600 624 := @tile test 600 24 (by kernel_check_true)
private theorem rows624 : Holds test 624 648 := @tile test 624 24 (by kernel_check_true)

private theorem table : Holds test 0 648 := (join (join (join (join rows0 (join rows24 rows48)) (join rows72 (join rows96 rows120))) (join (join rows144 (join rows168 rows192)) (join (join rows216 rows240) (join rows264 rows288)))) (join (join (join rows312 (join rows336 rows360)) (join (join rows384 rows408) (join rows432 rows456))) (join (join rows480 (join rows504 rows528)) (join (join rows552 rows576) (join rows600 rows624)))))

theorem price {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 648) (selected : heavy k.val=true)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 6 k.val)) :
    VisibleCensus.priceCheck d (fun _=>1) := by
  have rk := Archive.dims6 k.val (Nat.zero_le _) k.isLt
  have cost : 222≤Packed.value (Packed.costPlanes (Archive.basis 6 k.val)) 0 := by
    simpa only [test,selected,Bool.not_true,Bool.false_or,decide_eq_true_eq] using table k.val (Nat.zero_le _) k.isLt
  apply PhysicalLeaderMass.price d image (Archive.dim_of_rank rk) 222
  · rw [packed_mass rk];exact_mod_cast cost
  · intro p lo hi
    have all : ∀ a : Fin 11,6≤a.val →
        7*((2^a.val : ℕ):ℤ)≤2*(((2^(a.val-6):ℕ):ℤ)*222+8+max 0 (8*((a.val:ℤ)+1)-60)) := by decide
    exact all ⟨p,by omega⟩ lo

end Levine.RankSixMass
