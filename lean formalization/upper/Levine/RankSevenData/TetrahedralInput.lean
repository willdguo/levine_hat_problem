import Levine.RankSevenGenuineSpectrum
import Levine.RankSevenBitScores

/-! Read the twelve-bit tetrahedral score table on all eleven-bit chart
words at once. Each branching operation selects between two integer
tables by a single bit mask. -/

namespace Levine.RankSeven.TetrahedralInput

open Anchor Quotient QuotientBridge GraphicMinor SpaceCensus SpaceCensus.Packed
open RankEight.Fourier TetrahedralRows GenuineSpectrum
open private inputs from Levine.RankEightTetrahedronTransform

private def bounded : (d : ℕ)→Table d→Bool
  | 0,v => decide (0≤(show ℤ from v) ∧ (show ℤ from v)<16)
  | d+1,t => bounded d t.1 && bounded d t.2

private def packTable : (d : ℕ)→Table d→(Fin d→ℕ)→List ℕ
  | 0,v,_ => Caps.constant 4 v.toNat
  | d+1,t,f => Walsh.mix (f 0) (packTable d t.2 (Fin.tail f)) (packTable d t.1 (Fin.tail f))

private theorem four (d : ℕ) (t : Table d) (f : Fin d→ℕ) : (packTable d t f).length=4 := by
  induction d with
  | zero => rfl
  | succ d ih => simp only [packTable,Walsh.mix,List.length_zipWith,ih,inf_idem]

private theorem read (d : ℕ) (t : Table d) (good : bounded d t=true) (f : Fin d→ℕ)
    (w : Code) (x : Cube d) (axes : ∀ j,(f j).testBit w.val=decide (x j≠0)) :
    (value (packTable d t f) w:ℤ)=lookup d t x := by
  induction d with
  | zero =>
    have h : 0≤(show ℤ from t) ∧ (show ℤ from t)<16 := of_decide_eq_true good
    have small : t.toNat<2^4 := (Int.toNat_lt h.1).mpr h.2
    change (value (Caps.constant 4 t.toNat) w:ℤ)=t
    rw [Caps.constant_at _ _ _ small,Int.toNat_of_nonneg h.1]
  | succ d ih =>
    obtain ⟨left,right⟩:=Bool.and_eq_true_iff.mp good
    have tailAxes : ∀ j,(Fin.tail f j).testBit w.val=decide (Fin.tail x j≠0) := fun j=>axes j.succ
    rw [packTable,Walsh.mix_value _ _ _ _ (by rw [four,four]),axes 0]
    by_cases z:x 0=0
    · simpa [z,lookup] using
        ih t.1 left (Fin.tail f) (Fin.tail x) tailAxes
    · simpa [z,lookup] using
        ih t.2 right (Fin.tail f) (Fin.tail x) tailAxes

private theorem inputs_bounded : bounded 12 inputs=true := by decide +kernel

def pullback (f : Fin 12→ℕ) := packTable 12 inputs f

def axes (a : Fin 16) (s : Fin 3) (j : Fin 12) :=
  BitScores.mask (fun i=>genuineMap a s (coordinate i) j)

def columnAxes (cols : Fin 11→ℕ) (j : Fin 12) :=
  (List.ofFn (fun i:Fin 11=>if (cols i).testBit j.val then highMask i.val else 0)).foldr (· ^^^ ·) 0

theorem axis_columns (a : Fin 16) (s : Fin 3) (cols : Fin 11→ℕ)
    (hc : ∀ j,encode (genuineMap a s (coordinate j))=cols j) (j : Fin 12) :
    columnAxes cols j=axes a s j := by
  unfold columnAxes axes BitScores.mask
  apply congrArg (List.foldr (· ^^^ ·) 0)
  apply congrArg List.ofFn
  funext i
  rw [←hc,encode_testBit]
  rcases bit_cases (genuineMap a s (coordinate i) j) with z|z <;> simp [z]

theorem entry (a : Fin 16) (s : Fin 3) (cols : Fin 11→ℕ)
    (hc : ∀ j,encode (genuineMap a s (coordinate j))=cols j)
    (flags : Fin 12→ℕ) (hf : ∀ j,flags j=axes a s j)
    (p : List ℕ) (hp : p=pullback flags) (w : Code) : (value p w:ℤ)=primal cols w := by
  let L:=genuineMap a s
  let x:=vector w
  have roundTrip : encoded x=w := encoded_vector w
  have here (j : Fin 12) : (flags j).testBit w.val=decide (L x j≠0) := by
    rw [hf,axes,←roundTrip,BitScores.mask_at]
    let form : Q→ₗ[Bit] Bit := (LinearMap.proj j).comp L
    exact congrArg (fun b:Bit=>decide (b≠0)) (dual_ext form x)
  rw [hp,primal,←roundTrip,columns_correct L _ hc x,RankEight.atWord_encode,roundTrip]
  exact read 12 inputs inputs_bounded flags w (L x) here

end Levine.RankSeven.TetrahedralInput
