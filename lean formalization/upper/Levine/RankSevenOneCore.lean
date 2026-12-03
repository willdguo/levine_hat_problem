import Levine.RankSevenFastStars
import Levine.Quotient.CensusCosts

/-! All core graphs on the eight marked edges of rank-seven quotient row one.
The seven additional locations duplicate the first edge so the existing double-cover
search can be used without changing its fifteen-position representation. -/

namespace Levine.RankSeven.OneCore

open Anchor CutSpace QuotientBridge SpaceCensus Finset
open RankEight.Fourier GraphicMinor
open scoped BigOperators

set_option maxRecDepth 65536
set_option exponentiation.threshold 4096
set_option maxHeartbeats 24000000

def slot : Fin 15→Fin 15 := ![0,1,3,7,10,12,13,14,0,0,0,0,0,0,0]
def loc (j : Fin 15) := numbered (slot j)
def piv : Fin 4→Fin 15 := ![0,1,2,3]
def coeff : Fin 15→ℕ := ![1,2,4,8,11,13,14,15,1,1,1,1,1,1,1]

def field (s : Fin 15) : Module.Dual Bit Quotient.Q :=
  (LinearMap.proj (loc s) : (Point→Bit)→ₗ[Bit] Bit).comp (Ambient.packed 7 1)

def combination (s : Fin 15) : Module.Dual Bit Quotient.Q :=
  ∑ h : Fin 4,if (coeff s).testBit h.val then field (piv h) else 0

private theorem column_certificate : ∀ (s : Fin 15) (j : Fin 11),
    field s (coordinate j)=combination s (coordinate j) := by decide +kernel

theorem reconstruct (s : Fin 15) (x : Quotient.Q) : field s x=combination s x := by
  rw [←dual_ext (field s) x,←dual_ext (combination s) x]
  exact congrArg (fun f=>pairing f x) (funext (column_certificate s))

def expand (b : Quotient.Cube 4) := Quotient.encode (fun s : Fin 15=>
  ∑ h : Fin 4,if (coeff s).testBit h.val then b h else 0)

def family : List ℕ := [0,28,42,54,206,210,228,248,32585,32597,32611,32639,32647,32667,32685,32689]

private theorem expanded : ∀ c : Fin 16, expand (Codes.vector (k:=4) c)∈family := by decide +kernel

theorem family_complete (x : Quotient.Q) : Cores.tagAt loc (Ambient.packed 7 1 x)∈family := by
  let b : Quotient.Cube 4 := fun h=>field (piv h) x
  have eq : Cores.tagAt loc (Ambient.packed 7 1 x)=expand b := by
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
  [28,206,32611,32689],
  [28,210,32611,32685],
  [28,228,32611,32667],
  [28,248,32611,32647],
  [42,206,32597,32689],
  [42,210,32597,32685],
  [42,228,32597,32667],
  [42,248,32597,32647],
  [54,206,32585,32689],
  [54,210,32585,32685],
  [54,228,32585,32667],
  [54,248,32585,32647],
  [206,32639,32689],
  [210,32639,32685],
  [228,32639,32667],
  [248,32639,32647]]

private theorem small : ∀ m∈family,m<2^15 := by
  have ok : family.all (fun m=>decide (m<2^15))=true := by decide
  exact fun m hm=>of_decide_eq_true (List.all_eq_true.mp ok m hm)

private theorem enumerated : Cores.fastCheck family graphList=true := by decide +kernel

theorem physical_graphs {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 7 1)) :
    ∃ hats : List (Fin n),hats.Nodup ∧
      (hats.map (fun k=>Cores.tagAt loc (cutMap i j (GraphReduction.vertex k))))∈graphList ∧
      ∀ s,i (loc s)∈hats ∧ j (loc s)∈hats :=
  Cores.fastPhysical i j distinct loc family graphList small enumerated
    (Cores.ambient_stars i j 1 image loc family family_complete)

end Levine.RankSeven.OneCore
