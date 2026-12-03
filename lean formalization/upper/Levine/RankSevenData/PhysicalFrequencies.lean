import Levine.RankSevenData.MarkedCycles
import Levine.LowStarSearch

/-! The annihilator of a realized graph is determined by its vertex stars.
The ambient chart is injective. Lifting the cut of each single-hat word
therefore gives a generating list for the actual chart subspace. Each
star contributes one parity mask, and their intersection is the exact
annihilator, including when unused hats are present. -/

namespace Levine.RankSeven.PhysicalFrequencies

open Anchor CutSpace Quotient QuotientBridge GraphReduction RankEight.Fourier SpaceCensus SpaceCensus.Packed Finset
open scoped BigOperators Classical

def common (table : ℕ→ℕ) : List ℕ→ℕ
  | [] => fullMask
  | s::l => table s &&& common table l

theorem common_at (table : ℕ→ℕ) (l : List ℕ) (z : Code) :
    (common table l).testBit z.val=true ↔ ∀ s∈l,(table s).testBit z.val=true := by
  induction l with
  | nil => simp [common,at_fullMask]
  | cons _ _ ih => simp [common,Nat.testBit_and,ih]

def plane (z : Code) := fullMask ^^^ BitScores.mask (vector z)

theorem plane_at (x : Q) (v : Code) : (plane (encoded x)).testBit v.val=true ↔ pairing (vector v) x=0 := by
  change _ ↔ Quotient.dot (vector v) x=0
  have bit:=BitScores.mask_at x (vector v)
  rw [encoded_vector] at bit
  simp only [plane,Nat.testBit_xor,at_fullMask,vector_encoded,bit]
  simp [Quotient.dot,mul_comm]

theorem realized {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (loc : Fin 15→Point) (index : ℕ→Code)
    (read : ∀ x : Q,index (Cores.tagAt loc (Ambient.packed 7 k.val x))=encoded x)
    (hats : List (Fin n)) (ends : ∀ v,d.first v∈hats ∧ d.second v∈hats) (v : Code) :
    (common (plane ∘ index)
      (hats.map (fun a=>Cores.tagAt loc (cutMap d.first d.second (vertex a))))).testBit v.val=true ↔
      vector v∈orthogonal (Frozen.physical d k) := by
  let S:=LinearMap.range (cutMap d.first d.second)
  let T:=Frozen.physical d k
  let E:=Spectrum.charts d.first d.second image (Ambient.seven_rank k)
  let L : Observations n →ₗ[Bit] Q := T.subtype.comp (E.symm.toLinearMap.comp (cutMap d.first d.second).rangeRestrict)
  have lifts (u : Observations n) : Ambient.packed 7 k.val (L u)=cutMap d.first d.second u := by
    let c : S:=⟨_,LinearMap.mem_range_self _ u⟩
    exact (Spectrum.charts_apply d.first d.second image (Ambient.seven_rank k) (E.symm c)).symm.trans
      (congrArg Subtype.val (E.apply_symm_apply c))
  have charAt (a : Fin n) : (plane (index (Cores.tagAt loc (cutMap d.first d.second (vertex a))))).testBit v.val=true ↔
      pairing (vector v) (L (vertex a))=0 := by rw [←lifts,read,plane_at]
  rw [common_at,mem_orthogonal]
  constructor
  · intro all x hx
    have good (a : Fin n) : pairing (vector v) (L (vertex a))=0 := by
      by_cases ha:a∈hats
      · exact (charAt a).mp (all _ (List.mem_map_of_mem ha))
      · have zero : cutMap d.first d.second (vertex a)=0 := by
          funext p
          have hl : a≠d.first p := fun eq=>ha (eq ▸ (ends p).1)
          have hr : a≠d.second p := fun eq=>ha (eq ▸ (ends p).2)
          simp [star_value,hl,hr]
        have x0 : L (vertex a)=0 := Ambient.packed_injective (Ambient.seven_rank k)
          ((lifts _).trans (zero.trans (map_zero _).symm))
        rw [x0,map_zero]
    obtain ⟨u,hu⟩:=hx
    have eq : L u=x := Ambient.packed_injective (Ambient.seven_rank k) ((lifts _).trans hu)
    rw [←eq,←sum_vertices u,map_sum,map_sum]
    simp only [map_smul,good,smul_zero,sum_const_zero]
  · intro all s hs
    obtain ⟨a,_,rfl⟩:=List.mem_map.mp hs
    exact (charAt a).mpr (all _ ⟨vertex a,(lifts _).symm⟩)

end Levine.RankSeven.PhysicalFrequencies
