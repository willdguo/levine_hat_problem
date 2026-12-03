import Levine.RankSevenFastStars
import Levine.Quotient.CensusCosts

/-! All core graphs on the nine marked edges of rank-seven quotient row four.
The six additional locations duplicate the first edge so the existing double-cover
search can be used without changing its fifteen-position representation. -/

namespace Levine.RankSeven.FourCore

open Anchor CutSpace QuotientBridge SpaceCensus Finset
open RankEight.Fourier GraphicMinor
open scoped BigOperators

set_option maxRecDepth 65536
set_option exponentiation.threshold 4096
set_option maxHeartbeats 24000000

def slot : Fin 15→Fin 15 := ![0,1,3,7,10,11,12,13,14,0,0,0,0,0,0]
def loc (j : Fin 15) := numbered (slot j)
def piv : Fin 5→Fin 15 := ![0,1,2,3,4]
def coeff : Fin 15→ℕ := ![1,2,4,8,16,12,13,14,20,1,1,1,1,1,1]

def field (s : Fin 15) : Module.Dual Bit Quotient.Q :=
  (LinearMap.proj (loc s) : (Point→Bit)→ₗ[Bit] Bit).comp (Ambient.packed 7 4)

def combination (s : Fin 15) : Module.Dual Bit Quotient.Q :=
  ∑ h : Fin 5,if (coeff s).testBit h.val then field (piv h) else 0

private theorem column_certificate : ∀ (s : Fin 15) (j : Fin 11),
    field s (coordinate j)=combination s (coordinate j) := by decide +kernel

theorem reconstruct (s : Fin 15) (x : Quotient.Q) : field s x=combination s x := by
  rw [←dual_ext (field s) x,←dual_ext (combination s) x]
  exact congrArg (fun f=>pairing f x) (funext (column_certificate s))

def expand (b : Quotient.Cube 5) := Quotient.encode (fun s : Fin 15=>
  ∑ h : Fin 5,if (coeff s).testBit h.val then b h else 0)

def family : List ℕ := [0,28,106,118,130,158,232,244,268,272,358,378,398,402,484,504,32299,32311,32321,32349,32425,32437,32451,32479,32551,32571,32589,32593,32677,32697,32719,32723]

private theorem expanded : ∀ c : Fin 32, expand (Codes.vector (k:=5) c)∈family := by decide +kernel

theorem family_complete (x : Quotient.Q) : Cores.tagAt loc (Ambient.packed 7 4 x)∈family := by
  let b : Quotient.Cube 5 := fun h=>field (piv h) x
  have eq : Cores.tagAt loc (Ambient.packed 7 4 x)=expand b := by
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
  [28,106,130,272,32321,32677],
  [28,106,130,32593,32677],
  [28,106,272,32451,32677],
  [28,106,402,32321,32677],
  [28,106,32677,32723],
  [28,130,232,272,32321,32551],
  [28,130,232,32551,32593],
  [28,130,272,358,32321,32425],
  [28,130,272,484,32299,32321],
  [28,130,358,32321,32697],
  [28,130,358,32425,32593],
  [28,130,378,32321,32677],
  [28,130,484,32299,32593],
  [28,130,484,32321,32571],
  [28,130,504,32321,32551],
  [28,232,272,32451,32551],
  [28,232,402,32321,32551],
  [28,232,32551,32723],
  [28,272,358,32425,32451],
  [28,272,484,32299,32451],
  [28,358,402,32321,32425],
  [28,358,32425,32723],
  [28,358,32451,32697],
  [28,378,32451,32677],
  [28,402,484,32299,32321],
  [28,484,32299,32723],
  [28,484,32451,32571],
  [28,504,32451,32551],
  [106,130,268,272,32321,32437],
  [106,130,268,32437,32593],
  [106,130,272,32349,32677],
  [106,130,272,32437,32589],
  [106,158,272,32321,32677],
  [106,158,32593,32677],
  [106,268,272,32437,32451],
  [106,268,402,32321,32437],
  [106,268,32437,32723],
  [106,272,398,32321,32437],
  [106,272,32437,32719],
  [106,272,32479,32677],
  [106,398,32437,32593],
  [106,402,32349,32677],
  [106,402,32437,32589],
  [118,130,268,272,32321,32425],
  [118,130,268,32321,32697],
  [118,130,268,32425,32593],
  [118,130,272,32425,32589],
  [118,130,32589,32697],
  [118,268,272,32425,32451],
  [118,268,402,32321,32425],
  [118,268,32425,32723],
  [118,268,32451,32697],
  [118,272,398,32321,32425],
  [118,272,32425,32719],
  [118,398,32321,32697],
  [118,398,32425,32593],
  [118,402,32425,32589],
  [118,32697,32719],
  [130,232,268,272,32311,32321],
  [130,232,268,32311,32593],
  [130,232,272,32311,32589],
  [130,232,272,32349,32551],
  [130,244,268,272,32299,32321],
  [130,244,268,32299,32593],
  [130,244,268,32321,32571],
  [130,244,272,32299,32589],
  [130,244,32571,32589],
  [130,268,378,32321,32437],
  [130,268,504,32311,32321],
  [130,272,358,32349,32425],
  [130,272,484,32299,32349],
  [130,358,32349,32697],
  [130,378,32349,32677],
  [130,378,32437,32589],
  [130,484,32349,32571],
  [130,504,32311,32589],
  [130,504,32349,32551],
  [158,232,272,32321,32551],
  [158,232,32551,32593],
  [158,272,358,32321,32425],
  [158,272,484,32299,32321],
  [158,358,32321,32697],
  [158,358,32425,32593],
  [158,378,32321,32677],
  [158,484,32299,32593],
  [158,484,32321,32571],
  [158,504,32321,32551],
  [232,268,272,32311,32451],
  [232,268,402,32311,32321],
  [232,268,32311,32723],
  [232,272,398,32311,32321],
  [232,272,32311,32719],
  [232,272,32479,32551],
  [232,398,32311,32593],
  [232,402,32311,32589],
  [232,402,32349,32551],
  [244,268,272,32299,32451],
  [244,268,402,32299,32321],
  [244,268,32299,32723],
  [244,268,32451,32571],
  [244,272,398,32299,32321],
  [244,272,32299,32719],
  [244,398,32299,32593],
  [244,398,32321,32571],
  [244,402,32299,32589],
  [244,32571,32719],
  [268,378,32437,32451],
  [268,504,32311,32451],
  [272,358,32425,32479],
  [272,484,32299,32479],
  [358,402,32349,32425],
  [358,32479,32697],
  [378,398,32321,32437],
  [378,32437,32719],
  [378,32479,32677],
  [398,504,32311,32321],
  [402,484,32299,32349],
  [484,32479,32571],
  [504,32311,32719],
  [504,32479,32551]]

private theorem small : ∀ m∈family,m<2^15 := by
  have ok : family.all (fun m=>decide (m<2^15))=true := by decide
  exact fun m hm=>of_decide_eq_true (List.all_eq_true.mp ok m hm)

private theorem enumerated : Cores.fastCheck family graphList=true := by decide +kernel

theorem physical_graphs {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 7 4)) :
    ∃ hats : List (Fin n),hats.Nodup ∧
      (hats.map (fun k=>Cores.tagAt loc (cutMap i j (GraphReduction.vertex k))))∈graphList ∧
      ∀ s,i (loc s)∈hats ∧ j (loc s)∈hats :=
  Cores.fastPhysical i j distinct loc family graphList small enumerated
    (Cores.ambient_stars i j 4 image loc family family_complete)

end Levine.RankSeven.FourCore
