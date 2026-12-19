import Levine.RankSixSigned.PageScore
import Levine.SmallCutWords

/-! Average the upper envelope over the *actual* cut space. Each of the
two partial sums can be evaluated simultaneously at all page keys by
adding the binary tables of the cuts having the selected hub bit. -/

namespace Levine.RankSixSigned

open Anchor CutSpace FiniteGame QuotientBridge GradientMixture
open GradientMask (signBits cutBits read_pack pack)
open GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed
open PhysicalCutMasks Finset FixedSpaces.Bridge
open private covers from Levine.SignedStarBridge
open private uniform_spread from Levine.LowSignedUniform
open private pack_word from Levine.SmallCutWords
open private total_members from Levine.PhysicalCutMaskBatch
open private balanced balanced_value from Levine.LowSignedUniformArithmetic
open scoped BigOperators

set_option maxHeartbeats 1800000
set_option exponentiation.threshold 4096
set_option maxRecDepth 65536

variable {n r k m : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

private theorem options_nonempty : (options free 0).toFinset.Nonempty :=
  ⟨0,by decide⟩

noncomputable def envelope (z : Bit → Fin 64) (w : Weights) (c : Point → Bit) : ℤ :=
  (options free 0).toFinset.sup' options_nonempty fun y =>
    spreadBound w (pack c) (LowSigned.orientation (key64 (z (c hub))).val ^^^ y)

theorem high_envelope (model : PageModel i j) (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (high : GraphRelabel.High i j f) (w : Weights) (pos : ∃ u, 0 < w u) :
    16*(Fintype.card (Members r m):ℤ)*(∑ u,(w u:ℤ)) <
      5*∑ x : Members r m, envelope model.row w (signBits (field k x.val)) := by
  have bound (X : Observations n) :
      signedScore w i j X ≤ envelope model.row w (cutMap i j X) := by
    obtain ⟨y,mem,_,eq⟩ := model.realizes X _ (read_pack _)
    have e := eq w
    rw [read_pack] at e
    rw [e]
    unfold envelope
    exact Finset.le_sup' (s := (options free 0).toFinset)
      (fun t => spreadBound w (pack (cutMap i j X))
        (LowSigned.orientation (key64 (model.row (cutMap i j X hub))).val ^^^ t))
      (List.mem_toFinset.mpr mem)
  have h := shifted_screen rep chart rank high w pos 0 (fun c => 2*envelope model.row w c)
    (by intro X; simp only [add_zero,two_mul]; exact add_le_add (bound X) (bound X))
  unfold exceeds at h
  rw [←Finset.mul_sum] at h
  linarith only [h]

abbrev Sheets := Cells 6 → Sheet free

def tableSum (s : Sheets) (m : ℕ) (b : Bool) : Planes :=
  balanced 10 (List.ofFn fun x : Cells 6 =>
    if m.testBit x.val && ((s x).profile.cut.testBit 1 == b) then (s x).profile.table else [])

def readSum (s : Sheets) (m : ℕ) (b : Bool) (z : Fin 64) : ℕ :=
  value (tableSum s m b) (code (xorIndex (key64 z) (GradientSyndrome.key 0)))

private theorem readSum_eq (s : Sheets) (m : ℕ) (b : Bool) (z : Fin 64) :
    (readSum s m b z : ℤ) = ∑ x : Members 6 m,
      if (s x.val).profile.cut.testBit 1 = b then
        (value (s x.val).profile.table (code (xorIndex (key64 z) (GradientSyndrome.key 0))) : ℤ)
      else 0 := by
  rw [←total_members m (fun x : Cells 6 => if (s x).profile.cut.testBit 1 = b then
    (value (s x).profile.table (code (xorIndex (key64 z) (GradientSyndrome.key 0))) : ℤ) else 0)]
  rw [readSum,tableSum,balanced_value,List.map_ofFn,List.sum_ofFn,Nat.cast_sum]
  apply sum_congr rfl
  intro x _
  cases a : m.testBit x.val <;> cases d : (s x).profile.cut.testBit 1 <;> cases b <;>
    simp [switch,a,d,SpaceCensus.Packed.value]

private theorem chooseBit (c : ℕ) (g : Bit → ℤ) :
    g (signBits c hub) ≤ (if c.testBit 1 = false then g 0 else 0) +
      (if c.testBit 1 = true then g 1 else 0) := by
  have eq : signBits c hub = if c.testBit 1 then 1 else 0 := by
    simp only [signBits,cutBits,hub,numbered.symm_apply_apply] <;> rfl
  rw [eq]
  cases h : c.testBit 1 <;> simp

theorem high_totals (model : PageModel i j) (rep : Represents 6 251 m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251))
    (rank : Module.finrank Bit (decode (Archive.basis 6 251)) = 6)
    (high : GraphRelabel.High i j f) (s : Sheets)
    (matchesCut : ∀ x, (s x).profile.cut = field 251 x) :
    6 * Fintype.card (Members 6 m) <
      readSum s m false (model.row 0) + readSum s m true (model.row 1) := by
  have large := high_envelope model rep chart rank high (fun _ => 1) ⟨0,by decide⟩
  norm_num [Finset.sum_const] at large
  have total : (∑ x : Members 6 m, envelope model.row (fun _ => 1) (signBits (field 251 x.val))) ≤
      8*((readSum s m false (model.row 0) : ℤ) + readSum s m true (model.row 1)) := by
    rw [readSum_eq,readSum_eq,←Finset.sum_add_distrib,Finset.mul_sum]
    apply sum_le_sum
    intro x _
    rw [envelope,pack_word _ (field_small _ _)]
    apply Finset.sup'_le
    intro y hy
    have bound := fun z => covers (s x.val).profile free (s x.val).stable 0 y
      (List.mem_toFinset.mp hy) (key64 z)
    rw [uniform_spread, ←matchesCut]
    apply mul_le_mul_of_nonneg_left _ (by decide : (0:ℤ) ≤ 8)
    let q := (s x.val).profile
    refine (bound (model.row (signBits q.cut hub))).trans ?_
    exact chooseBit q.cut (fun b => (value q.table
      (code (xorIndex (key64 (model.row b)) (GradientSyndrome.key 0))) : ℤ))
  zify
  linarith only [total,large]

end Levine.RankSixSigned
