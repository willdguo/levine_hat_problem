import Levine.RankSevenFastStars
import Levine.Quotient.CensusCosts

/-! The complete list of vertex-star patterns on the marked edges of rank-seven
archive row 13. Repeated slots pad the graph to the fifteen positions of the double-cover checker. -/

namespace Levine.RankSeven.ArchiveCore13

open Anchor CutSpace QuotientBridge SpaceCensus Finset
open RankEight.Fourier GraphicMinor
open scoped BigOperators

set_option maxRecDepth 65536
set_option exponentiation.threshold 4096
set_option maxHeartbeats 24000000

def slot : Fin 15→Fin 15 := ![1,7,8,9,10,11,12,13,14,1,1,1,1,1,1]
def loc (j : Fin 15) := numbered (slot j)
def piv : Fin 5→Fin 15 := ![0,1,2,5,6]
def coeff : Fin 15→ℕ := ![1,2,4,3,5,8,16,9,17,1,1,1,1,1,1]

def field (s : Fin 15) : Module.Dual Bit Quotient.Q :=
  (LinearMap.proj (loc s) : (Point→Bit)→ₗ[Bit] Bit).comp (Ambient.packed 7 13)

def combination (s : Fin 15) : Module.Dual Bit Quotient.Q :=
  ∑ h : Fin 5,if (coeff s).testBit h.val then field (piv h) else 0

private theorem column_certificate : ∀ (s : Fin 15) (j : Fin 11),
    field s (coordinate j)=combination s (coordinate j) := by decide +kernel

theorem reconstruct (s : Fin 15) (x : Quotient.Q) : field s x=combination s x := by
  rw [←dual_ext (field s) x,←dual_ext (combination s) x]
  exact congrArg (fun f=>pairing f x) (funext (column_certificate s))

def expand (b : Quotient.Cube 5) := Quotient.encode (fun s : Fin 15=>
  ∑ h : Fin 5,if (coeff s).testBit h.val then b h else 0)

def family : List ℕ := [0,10,20,30,160,170,180,190,320,330,340,350,480,490,500,510,32359,32365,32371,32377,32455,32461,32467,32473,32551,32557,32563,32569,32647,32653,32659,32665]

private theorem expanded : ∀ c : Fin 32, expand (Codes.vector (k:=5) c)∈family := by decide +kernel

theorem family_complete (x : Quotient.Q) : Cores.tagAt loc (Ambient.packed 7 13 x)∈family := by
  let b : Quotient.Cube 5 := fun h=>field (piv h) x
  have eq : Cores.tagAt loc (Ambient.packed 7 13 x)=expand b := by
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
  [10,20,160,320,32359,32665],
  [10,20,160,320,32365,32659],
  [10,20,160,320,32371,32653],
  [10,20,160,320,32377,32647],
  [10,20,160,320,32455,32569],
  [10,20,160,320,32461,32563],
  [10,20,160,320,32467,32557],
  [10,20,160,320,32473,32551],
  [10,20,480,32359,32665],
  [10,20,480,32365,32659],
  [10,20,480,32371,32653],
  [10,20,480,32377,32647],
  [10,20,480,32455,32569],
  [10,20,480,32461,32563],
  [10,20,480,32467,32557],
  [10,20,480,32473,32551],
  [10,160,340,32359,32665],
  [10,160,340,32365,32659],
  [10,160,340,32371,32653],
  [10,160,340,32377,32647],
  [10,160,340,32455,32569],
  [10,160,340,32461,32563],
  [10,160,340,32467,32557],
  [10,160,340,32473,32551],
  [10,180,320,32359,32665],
  [10,180,320,32365,32659],
  [10,180,320,32371,32653],
  [10,180,320,32377,32647],
  [10,180,320,32455,32569],
  [10,180,320,32461,32563],
  [10,180,320,32467,32557],
  [10,180,320,32473,32551],
  [10,500,32359,32665],
  [10,500,32365,32659],
  [10,500,32371,32653],
  [10,500,32377,32647],
  [10,500,32455,32569],
  [10,500,32461,32563],
  [10,500,32467,32557],
  [10,500,32473,32551],
  [20,160,330,32359,32665],
  [20,160,330,32365,32659],
  [20,160,330,32371,32653],
  [20,160,330,32377,32647],
  [20,160,330,32455,32569],
  [20,160,330,32461,32563],
  [20,160,330,32467,32557],
  [20,160,330,32473,32551],
  [20,170,320,32359,32665],
  [20,170,320,32365,32659],
  [20,170,320,32371,32653],
  [20,170,320,32377,32647],
  [20,170,320,32455,32569],
  [20,170,320,32461,32563],
  [20,170,320,32467,32557],
  [20,170,320,32473,32551],
  [20,490,32359,32665],
  [20,490,32365,32659],
  [20,490,32371,32653],
  [20,490,32377,32647],
  [20,490,32455,32569],
  [20,490,32461,32563],
  [20,490,32467,32557],
  [20,490,32473,32551],
  [30,160,320,32359,32665],
  [30,160,320,32365,32659],
  [30,160,320,32371,32653],
  [30,160,320,32377,32647],
  [30,160,320,32455,32569],
  [30,160,320,32461,32563],
  [30,160,320,32467,32557],
  [30,160,320,32473,32551],
  [30,480,32359,32665],
  [30,480,32365,32659],
  [30,480,32371,32653],
  [30,480,32377,32647],
  [30,480,32455,32569],
  [30,480,32461,32563],
  [30,480,32467,32557],
  [30,480,32473,32551],
  [160,350,32359,32665],
  [160,350,32365,32659],
  [160,350,32371,32653],
  [160,350,32377,32647],
  [160,350,32455,32569],
  [160,350,32461,32563],
  [160,350,32467,32557],
  [160,350,32473,32551],
  [170,340,32359,32665],
  [170,340,32365,32659],
  [170,340,32371,32653],
  [170,340,32377,32647],
  [170,340,32455,32569],
  [170,340,32461,32563],
  [170,340,32467,32557],
  [170,340,32473,32551],
  [180,330,32359,32665],
  [180,330,32365,32659],
  [180,330,32371,32653],
  [180,330,32377,32647],
  [180,330,32455,32569],
  [180,330,32461,32563],
  [180,330,32467,32557],
  [180,330,32473,32551],
  [190,320,32359,32665],
  [190,320,32365,32659],
  [190,320,32371,32653],
  [190,320,32377,32647],
  [190,320,32455,32569],
  [190,320,32461,32563],
  [190,320,32467,32557],
  [190,320,32473,32551],
  [510,32359,32665],
  [510,32365,32659],
  [510,32371,32653],
  [510,32377,32647],
  [510,32455,32569],
  [510,32461,32563],
  [510,32467,32557],
  [510,32473,32551]]

private theorem small : ∀ m∈family,m<2^15 := by
  have ok : family.all (fun m=>decide (m<2^15))=true := by decide
  exact fun m hm=>of_decide_eq_true (List.all_eq_true.mp ok m hm)

private theorem enumerated : Cores.fastCheck family graphList=true := by decide +kernel

theorem physical_graphs {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 7 13)) :
    ∃ hats : List (Fin n),hats.Nodup ∧
      (hats.map (fun k=>Cores.tagAt loc (cutMap i j (GraphReduction.vertex k))))∈graphList ∧
      ∀ s,i (loc s)∈hats ∧ j (loc s)∈hats :=
  Cores.fastPhysical i j distinct loc family graphList small enumerated
    (Cores.ambient_stars i j 13 image loc family family_complete)

end Levine.RankSeven.ArchiveCore13
