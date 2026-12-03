import Levine.RankSevenData.GlueBoxTables
import Levine.RankSevenData.LocalPrice

/-! Zero in the search table excludes a frequency with vanishing
syndrome. Every physical frequency has its shifted coefficient increased
by one, including the zero frequency. -/

namespace Levine.RankSeven.GlueCost

open Anchor Quotient SpaceCensus SpaceCensus.Packed RankEight.Fourier

def positivePlanes (q : List ℕ) :=
  (GradientPacked.plus q [fullMask]).map (fun a=>a &&& FrequencyTree.startMask)

private theorem mask_value (m : ℕ) (q : List ℕ) (w : Code) (bit : m.testBit w.val=true) :
    value (q.map (fun a=>a &&& m)) w=value q w := by
  induction q with
  | nil => rfl
  | cons a l ih => simp only [List.map_cons,value,Nat.testBit_and,bit,Bool.and_true,ih]

theorem admissible {T : Submodule Bit Q} (covers : T⊔LinearMap.range (Ambient.formal 7)=⊤)
    (v : orthogonal T) : FrequencyTree.startMask.testBit (encoded v.val).val=true := by
  by_cases hz:FrequencyTree.tag (encoded v.val)=0
  · have zero : v=0 := Ambient.syndrome_injective T covers (by
      change Ambient.syndrome (r:=7) v.val=Ambient.syndrome (r:=7) (0:Q)
      rw [←FrequencyTree.encoded_tag,hz]
      decide)
    have enc : encoded v.val=0 := by
      rw [zero]
      apply Fin.ext
      simp [encoded,encode]
    simp [FrequencyTree.startMask,enc]
  · have ns : Ambient.syndrome (r := 7) v.val ≠ 0 := by
      simpa only [FrequencyTree.encoded_tag] using hz
    simp [FrequencyTree.startMask,Nat.testBit_or,Nat.testBit_xor,Caps.scope_at,at_fullMask,ns]

theorem positive_at (q : List ℕ) (w : Code) (bit : FrequencyTree.startMask.testBit w.val=true) :
    value (positivePlanes q) w=value q w+1 := by
  rw [positivePlanes,mask_value _ _ _ bit,GradientPacked.plus_value]
  simp [value,bitVal,at_fullMask]

def limit (offset amount size : ℕ) := (offset+1)*size + 16*amount*2048/5

theorem enough (q : List ℕ) (offset amount : ℕ) (xs : List Code)
    (valid : ∀ w∈xs,FrequencyTree.startMask.testBit w.val=true)
    (small : (xs.map (value (positivePlanes q))).sum≤limit offset amount xs.length) :
    LocalPrice.Enough q offset amount xs := by
  have difference (L : List Code) (ok : ∀ w∈L,FrequencyTree.startMask.testBit w.val=true) :
      (L.map (fun v=>(value q v:ℤ)-offset)).sum=
        ((L.map (value (positivePlanes q))).sum:ℤ)-((offset:ℤ)+1)*L.length := by
    induction L with
    | nil => simp
    | cons a l ih =>
      simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.cast_succ,Nat.cast_add,
        positive_at q a (ok a (List.mem_cons_self ..)),ih (fun z hz=>ok z (List.mem_cons_of_mem _ hz))]
      push_cast
      ring
  unfold LocalPrice.Enough
  rw [difference xs valid]
  have h5 : 5*(16*amount*2048/5)≤16*amount*2048 := by omega
  have total : (((xs.map (value (positivePlanes q))).sum:ℕ):ℤ)≤
       ((offset:ℤ)+1)*xs.length+(16*amount*2048/5:ℕ) := by exact_mod_cast small
  have bound : (5:ℤ)*(16*amount*2048/5:ℕ)≤16*(amount:ℤ)*2048 := by exact_mod_cast h5
  linarith

end Levine.RankSeven.GlueCost
