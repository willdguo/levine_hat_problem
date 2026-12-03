import Levine.RankSevenFastStars
import Levine.Quotient.CensusCosts

/-! The complete list of vertex-star patterns on the marked edges of rank-seven
archive row 16. Repeated slots pad the graph to the fifteen positions of the double-cover checker. -/

namespace Levine.RankSeven.ArchiveCore16

open Anchor CutSpace QuotientBridge SpaceCensus Finset
open RankEight.Fourier GraphicMinor
open scoped BigOperators

set_option maxRecDepth 65536
set_option exponentiation.threshold 4096
set_option maxHeartbeats 24000000

def slot : Fin 15→Fin 15 := ![0,1,3,5,7,9,11,12,13,0,0,0,0,0,0]
def loc (j : Fin 15) := numbered (slot j)
def piv : Fin 5→Fin 15 := ![0,1,2,3,4]
def coeff : Fin 15→ℕ := ![1,2,4,8,16,28,20,21,22,1,1,1,1,1,1]

def field (s : Fin 15) : Module.Dual Bit Quotient.Q :=
  (LinearMap.proj (loc s) : (Point→Bit)→ₗ[Bit] Bit).comp (Ambient.packed 7 16)

def combination (s : Fin 15) : Module.Dual Bit Quotient.Q :=
  ∑ h : Fin 5,if (coeff s).testBit h.val then field (piv h) else 0

private theorem column_certificate : ∀ (s : Fin 15) (j : Fin 11),
    field s (coordinate j)=combination s (coordinate j) := by decide +kernel

theorem reconstruct (s : Fin 15) (x : Quotient.Q) : field s x=combination s x := by
  rw [←dual_ext (field s) x,←dual_ext (combination s) x]
  exact congrArg (fun f=>pairing f x) (funext (column_certificate s))

def expand (b : Quotient.Cube 5) := Quotient.encode (fun s : Fin 15=>
  ∑ h : Fin 5,if (coeff s).testBit h.val then b h else 0)

def family : List ℕ := [0,20,40,60,206,218,230,242,258,278,298,318,460,472,484,496,32335,32347,32359,32371,32385,32405,32425,32445,32589,32601,32613,32625,32643,32663,32683,32703]

private theorem expanded : ∀ c : Fin 32, expand (Codes.vector (k:=5) c)∈family := by decide +kernel

theorem family_complete (x : Quotient.Q) : Cores.tagAt loc (Ambient.packed 7 16 x)∈family := by
  let b : Quotient.Cube 5 := fun h=>field (piv h) x
  have eq : Cores.tagAt loc (Ambient.packed 7 16 x)=expand b := by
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
  [20,40,206,258,32385,32625],
  [20,40,206,32625,32643],
  [20,40,218,258,32385,32613],
  [20,40,218,32613,32643],
  [20,40,230,258,32385,32601],
  [20,40,230,32601,32643],
  [20,40,242,258,32385,32589],
  [20,40,242,32589,32643],
  [20,40,258,460,32371,32385],
  [20,40,258,472,32359,32385],
  [20,40,258,484,32347,32385],
  [20,40,258,496,32335,32385],
  [20,40,460,32371,32643],
  [20,40,472,32359,32643],
  [20,40,484,32347,32643],
  [20,40,496,32335,32643],
  [20,206,258,32425,32625],
  [20,206,298,32385,32625],
  [20,206,32625,32683],
  [20,218,258,32425,32613],
  [20,218,298,32385,32613],
  [20,218,32613,32683],
  [20,230,258,32425,32601],
  [20,230,298,32385,32601],
  [20,230,32601,32683],
  [20,242,258,32425,32589],
  [20,242,298,32385,32589],
  [20,242,32589,32683],
  [20,258,460,32371,32425],
  [20,258,472,32359,32425],
  [20,258,484,32347,32425],
  [20,258,496,32335,32425],
  [20,298,460,32371,32385],
  [20,298,472,32359,32385],
  [20,298,484,32347,32385],
  [20,298,496,32335,32385],
  [20,460,32371,32683],
  [20,472,32359,32683],
  [20,484,32347,32683],
  [20,496,32335,32683],
  [40,206,258,32405,32625],
  [40,206,278,32385,32625],
  [40,206,32625,32663],
  [40,218,258,32405,32613],
  [40,218,278,32385,32613],
  [40,218,32613,32663],
  [40,230,258,32405,32601],
  [40,230,278,32385,32601],
  [40,230,32601,32663],
  [40,242,258,32405,32589],
  [40,242,278,32385,32589],
  [40,242,32589,32663],
  [40,258,460,32371,32405],
  [40,258,472,32359,32405],
  [40,258,484,32347,32405],
  [40,258,496,32335,32405],
  [40,278,460,32371,32385],
  [40,278,472,32359,32385],
  [40,278,484,32347,32385],
  [40,278,496,32335,32385],
  [40,460,32371,32663],
  [40,472,32359,32663],
  [40,484,32347,32663],
  [40,496,32335,32663],
  [60,206,258,32385,32625],
  [60,206,32625,32643],
  [60,218,258,32385,32613],
  [60,218,32613,32643],
  [60,230,258,32385,32601],
  [60,230,32601,32643],
  [60,242,258,32385,32589],
  [60,242,32589,32643],
  [60,258,460,32371,32385],
  [60,258,472,32359,32385],
  [60,258,484,32347,32385],
  [60,258,496,32335,32385],
  [60,460,32371,32643],
  [60,472,32359,32643],
  [60,484,32347,32643],
  [60,496,32335,32643],
  [206,258,32445,32625],
  [206,278,32425,32625],
  [206,298,32405,32625],
  [206,318,32385,32625],
  [206,32625,32703],
  [218,258,32445,32613],
  [218,278,32425,32613],
  [218,298,32405,32613],
  [218,318,32385,32613],
  [218,32613,32703],
  [230,258,32445,32601],
  [230,278,32425,32601],
  [230,298,32405,32601],
  [230,318,32385,32601],
  [230,32601,32703],
  [242,258,32445,32589],
  [242,278,32425,32589],
  [242,298,32405,32589],
  [242,318,32385,32589],
  [242,32589,32703],
  [258,460,32371,32445],
  [258,472,32359,32445],
  [258,484,32347,32445],
  [258,496,32335,32445],
  [278,460,32371,32425],
  [278,472,32359,32425],
  [278,484,32347,32425],
  [278,496,32335,32425],
  [298,460,32371,32405],
  [298,472,32359,32405],
  [298,484,32347,32405],
  [298,496,32335,32405],
  [318,460,32371,32385],
  [318,472,32359,32385],
  [318,484,32347,32385],
  [318,496,32335,32385],
  [460,32371,32703],
  [472,32359,32703],
  [484,32347,32703],
  [496,32335,32703]]

private theorem small : ∀ m∈family,m<2^15 := by
  have ok : family.all (fun m=>decide (m<2^15))=true := by decide
  exact fun m hm=>of_decide_eq_true (List.all_eq_true.mp ok m hm)

private theorem enumerated : Cores.fastCheck family graphList=true := by decide +kernel

theorem physical_graphs {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 7 16)) :
    ∃ hats : List (Fin n),hats.Nodup ∧
      (hats.map (fun k=>Cores.tagAt loc (cutMap i j (GraphReduction.vertex k))))∈graphList ∧
      ∀ s,i (loc s)∈hats ∧ j (loc s)∈hats :=
  Cores.fastPhysical i j distinct loc family graphList small enumerated
    (Cores.ambient_stars i j 16 image loc family family_complete)

end Levine.RankSeven.ArchiveCore16
