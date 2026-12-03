import Levine.RankSevenFastStars
import Levine.Quotient.CensusCosts

/-! The complete list of vertex-star patterns on the marked edges of rank-seven
archive row 0. Repeated slots pad the graph to the fifteen positions of the double-cover checker. -/

namespace Levine.RankSeven.ArchiveCore00

open Anchor CutSpace QuotientBridge SpaceCensus Finset
open RankEight.Fourier GraphicMinor
open scoped BigOperators

set_option maxRecDepth 65536
set_option exponentiation.threshold 4096
set_option maxHeartbeats 24000000

def slot : Fin 15→Fin 15 := ![0,1,3,7,11,12,13,14,0,0,0,0,0,0,0]
def loc (j : Fin 15) := numbered (slot j)
def piv : Fin 4→Fin 15 := ![0,1,2,3]
def coeff : Fin 15→ℕ := ![1,2,4,8,12,13,14,15,1,1,1,1,1,1,1]

def field (s : Fin 15) : Module.Dual Bit Quotient.Q :=
  (LinearMap.proj (loc s) : (Point→Bit)→ₗ[Bit] Bit).comp (Ambient.packed 7 0)

def combination (s : Fin 15) : Module.Dual Bit Quotient.Q :=
  ∑ h : Fin 4,if (coeff s).testBit h.val then field (piv h) else 0

private theorem column_certificate : ∀ (s : Fin 15) (j : Fin 11),
    field s (coordinate j)=combination s (coordinate j) := by decide +kernel

theorem reconstruct (s : Fin 15) (x : Quotient.Q) : field s x=combination s x := by
  rw [←dual_ext (field s) x,←dual_ext (combination s) x]
  exact congrArg (fun f=>pairing f x) (funext (column_certificate s))

def expand (b : Quotient.Cube 4) := Quotient.encode (fun s : Fin 15=>
  ∑ h : Fin 4,if (coeff s).testBit h.val then b h else 0)

def family : List ℕ := [0,12,54,58,194,206,244,248,32597,32601,32611,32623,32663,32667,32673,32685]

private theorem expanded : ∀ c : Fin 16, expand (Codes.vector (k:=4) c)∈family := by decide +kernel

theorem family_complete (x : Quotient.Q) : Cores.tagAt loc (Ambient.packed 7 0 x)∈family := by
  let b : Quotient.Cube 4 := fun h=>field (piv h) x
  have eq : Cores.tagAt loc (Ambient.packed 7 0 x)=expand b := by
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
  [12,54,194,32601,32673],
  [12,58,194,32597,32673],
  [12,244,32611,32667],
  [12,248,32611,32663],
  [54,194,32601,32685],
  [54,206,32601,32673],
  [58,194,32597,32685],
  [58,206,32597,32673],
  [244,32623,32667],
  [248,32623,32663]]

private theorem small : ∀ m∈family,m<2^15 := by
  have ok : family.all (fun m=>decide (m<2^15))=true := by decide
  exact fun m hm=>of_decide_eq_true (List.all_eq_true.mp ok m hm)

private theorem enumerated : Cores.fastCheck family graphList=true := by decide +kernel

theorem physical_graphs {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 7 0)) :
    ∃ hats : List (Fin n),hats.Nodup ∧
      (hats.map (fun k=>Cores.tagAt loc (cutMap i j (GraphReduction.vertex k))))∈graphList ∧
      ∀ s,i (loc s)∈hats ∧ j (loc s)∈hats :=
  Cores.fastPhysical i j distinct loc family graphList small enumerated
    (Cores.ambient_stars i j 0 image loc family family_complete)

end Levine.RankSeven.ArchiveCore00
