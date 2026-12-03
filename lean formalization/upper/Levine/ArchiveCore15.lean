import Levine.RankSevenFastStars
import Levine.Quotient.CensusCosts

/-! The complete list of vertex-star patterns on the marked edges of rank-seven
archive row 15. Repeated slots pad the graph to the fifteen positions of the double-cover checker. -/

namespace Levine.RankSeven.ArchiveCore15

open Anchor CutSpace QuotientBridge SpaceCensus Finset
open RankEight.Fourier GraphicMinor
open scoped BigOperators

set_option maxRecDepth 65536
set_option exponentiation.threshold 4096
set_option maxHeartbeats 24000000

def slot : Fin 15→Fin 15 := ![0,1,3,5,7,9,11,13,14,0,0,0,0,0,0]
def loc (j : Fin 15) := numbered (slot j)
def piv : Fin 5→Fin 15 := ![0,1,2,3,4]
def coeff : Fin 15→ℕ := ![1,2,4,8,16,28,20,22,23,1,1,1,1,1,1]

def field (s : Fin 15) : Module.Dual Bit Quotient.Q :=
  (LinearMap.proj (loc s) : (Point→Bit)→ₗ[Bit] Bit).comp (Ambient.packed 7 15)

def combination (s : Fin 15) : Module.Dual Bit Quotient.Q :=
  ∑ h : Fin 5,if (coeff s).testBit h.val then field (piv h) else 0

private theorem column_certificate : ∀ (s : Fin 15) (j : Fin 11),
    field s (coordinate j)=combination s (coordinate j) := by decide +kernel

theorem reconstruct (s : Fin 15) (x : Quotient.Q) : field s x=combination s x := by
  rw [←dual_ext (field s) x,←dual_ext (combination s) x]
  exact congrArg (fun f=>pairing f x) (funext (column_certificate s))

def expand (b : Quotient.Cube 5) := Quotient.encode (fun s : Fin 15=>
  ∑ h : Fin 5,if (coeff s).testBit h.val then b h else 0)

def family : List ℕ := [0,20,40,60,78,90,102,114,386,406,426,446,460,472,484,496,32387,32407,32427,32447,32461,32473,32485,32497,32513,32533,32553,32573,32591,32603,32615,32627]

private theorem expanded : ∀ c : Fin 32, expand (Codes.vector (k:=5) c)∈family := by decide +kernel

theorem family_complete (x : Quotient.Q) : Cores.tagAt loc (Ambient.packed 7 15 x)∈family := by
  let b : Quotient.Cube 5 := fun h=>field (piv h) x
  have eq : Cores.tagAt loc (Ambient.packed 7 15 x)=expand b := by
    apply congrArg Quotient.encode
    funext s
    change field s x=_
    rw [reconstruct]
    simp only [combination,LinearMap.sum_apply,b]
    apply sum_congr rfl
    intro h _
    by_cases bit:(coeff s).testBit h.val=true <;> simp [bit]
  rw [eq,←Codes.vector_word b]
  exact expanded (Codes.word b)

def graphList : List (List ℕ) := [
  [20,40,78,386,32497,32513],
  [20,40,78,496,32387,32513],
  [20,40,90,386,32485,32513],
  [20,40,90,484,32387,32513],
  [20,40,102,386,32473,32513],
  [20,40,102,472,32387,32513],
  [20,40,114,386,32461,32513],
  [20,40,114,460,32387,32513],
  [20,40,386,32461,32627],
  [20,40,386,32473,32615],
  [20,40,386,32485,32603],
  [20,40,386,32497,32591],
  [20,40,460,32387,32627],
  [20,40,472,32387,32615],
  [20,40,484,32387,32603],
  [20,40,496,32387,32591],
  [20,78,386,32497,32553],
  [20,78,426,32497,32513],
  [20,78,496,32387,32553],
  [20,78,496,32427,32513],
  [20,90,386,32485,32553],
  [20,90,426,32485,32513],
  [20,90,484,32387,32553],
  [20,90,484,32427,32513],
  [20,102,386,32473,32553],
  [20,102,426,32473,32513],
  [20,102,472,32387,32553],
  [20,102,472,32427,32513],
  [20,114,386,32461,32553],
  [20,114,426,32461,32513],
  [20,114,460,32387,32553],
  [20,114,460,32427,32513],
  [20,426,32461,32627],
  [20,426,32473,32615],
  [20,426,32485,32603],
  [20,426,32497,32591],
  [20,460,32427,32627],
  [20,472,32427,32615],
  [20,484,32427,32603],
  [20,496,32427,32591],
  [40,78,386,32497,32533],
  [40,78,406,32497,32513],
  [40,78,496,32387,32533],
  [40,78,496,32407,32513],
  [40,90,386,32485,32533],
  [40,90,406,32485,32513],
  [40,90,484,32387,32533],
  [40,90,484,32407,32513],
  [40,102,386,32473,32533],
  [40,102,406,32473,32513],
  [40,102,472,32387,32533],
  [40,102,472,32407,32513],
  [40,114,386,32461,32533],
  [40,114,406,32461,32513],
  [40,114,460,32387,32533],
  [40,114,460,32407,32513],
  [40,406,32461,32627],
  [40,406,32473,32615],
  [40,406,32485,32603],
  [40,406,32497,32591],
  [40,460,32407,32627],
  [40,472,32407,32615],
  [40,484,32407,32603],
  [40,496,32407,32591],
  [60,78,386,32497,32513],
  [60,78,496,32387,32513],
  [60,90,386,32485,32513],
  [60,90,484,32387,32513],
  [60,102,386,32473,32513],
  [60,102,472,32387,32513],
  [60,114,386,32461,32513],
  [60,114,460,32387,32513],
  [60,386,32461,32627],
  [60,386,32473,32615],
  [60,386,32485,32603],
  [60,386,32497,32591],
  [60,460,32387,32627],
  [60,472,32387,32615],
  [60,484,32387,32603],
  [60,496,32387,32591],
  [78,386,32497,32573],
  [78,406,32497,32553],
  [78,426,32497,32533],
  [78,446,32497,32513],
  [78,496,32387,32573],
  [78,496,32407,32553],
  [78,496,32427,32533],
  [78,496,32447,32513],
  [90,386,32485,32573],
  [90,406,32485,32553],
  [90,426,32485,32533],
  [90,446,32485,32513],
  [90,484,32387,32573],
  [90,484,32407,32553],
  [90,484,32427,32533],
  [90,484,32447,32513],
  [102,386,32473,32573],
  [102,406,32473,32553],
  [102,426,32473,32533],
  [102,446,32473,32513],
  [102,472,32387,32573],
  [102,472,32407,32553],
  [102,472,32427,32533],
  [102,472,32447,32513],
  [114,386,32461,32573],
  [114,406,32461,32553],
  [114,426,32461,32533],
  [114,446,32461,32513],
  [114,460,32387,32573],
  [114,460,32407,32553],
  [114,460,32427,32533],
  [114,460,32447,32513],
  [446,32461,32627],
  [446,32473,32615],
  [446,32485,32603],
  [446,32497,32591],
  [460,32447,32627],
  [472,32447,32615],
  [484,32447,32603],
  [496,32447,32591]]

private theorem small : ∀ m∈family,m<2^15 := by
  have ok : family.all (fun m=>decide (m<2^15))=true := by decide
  exact fun m hm=>of_decide_eq_true (List.all_eq_true.mp ok m hm)

private theorem enumerated : Cores.fastCheck family graphList=true := by decide +kernel

theorem physical_graphs {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 7 15)) :
    ∃ hats : List (Fin n),hats.Nodup ∧
      (hats.map (fun k=>Cores.tagAt loc (cutMap i j (GraphReduction.vertex k))))∈graphList ∧
      ∀ s,i (loc s)∈hats ∧ j (loc s)∈hats :=
  Cores.fastPhysical i j distinct loc family graphList small enumerated
    (Cores.ambient_stars i j 15 image loc family family_complete)

end Levine.RankSeven.ArchiveCore15
