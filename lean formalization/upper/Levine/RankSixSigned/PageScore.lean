import Levine.RankSixSigned.CoreSigns

/-! A single pair of page keys works for every hat word and every price.
The correction on an off-page edge is its endpoint colour plus a constant
for each state of the hub cut, up to a common reversal. -/

namespace Levine.RankSixSigned

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus GradientMask
open GradientOrientation GradientMixture GradientDistance CensusOrientation
open FixedSpaces.Bridge (options)
open private option_mem from Levine.SignedStarBridge
open private bits_xor from Levine.GradientCutIndex

set_option maxHeartbeats 1800000

variable {n : ℕ} {i j : Point → Fin n}

structure PageModel (i j : Point → Fin n) where
  row : Bit → Fin 64
  offset : Bit → Point → Bit
  realizes : ∀ (X : Observations n) (c : ℕ), signBits c = cutMap i j X →
    let h := signBits c hub
    ∃ y ∈ options free 0,
      (∀ u ∈ free, signBits y (numbered u) =
        X (i (numbered u)) + offset h (numbered u) + X (i hub)) ∧
      ∀ w, signedScore w i j X =
        spreadBound w c (LowSigned.orientation (key64 (row h)).val ^^^ y)

private theorem bit_eq (a : Bit) : (if decide (a ≠ 0) then (1:Bit) else 0) = a :=
  (by decide : ∀ q : Bit, (if decide (q ≠ 0) then (1:Bit) else 0) = q) a

theorem page_model (different : ∀ v, i v ≠ j v)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251)) :
    Nonempty (PageModel i j) := by
  obtain ⟨o, sign⟩ := hub_signs different chart
  choose row t d agreement using fun h => core_cover (o h)
  let offset (h : Bit) (v : Point) :=
    bitRepresentative (key64 (row h)) v + phase (t h) (d h) v
  refine ⟨⟨row, offset, ?_⟩⟩
  intro X c eq
  let h := signBits c hub
  let e (v : Point) := X (i v) + offset h v + X (i hub)
  let sw (u : Fin 15) := decide (u ∈ free) && decide (e (numbered u) ≠ 0)
  let y := LowSigned.bits sw
  have member : y ∈ options free 0 := by
    have hm := option_mem free sw (fun _ => false) (by intro u hu; simp [sw,hu])
    simpa [LowSigned.bits] using hm
  have read (u : Fin 15) (hu : u ∈ free) : signBits y (numbered u) = e (numbered u) := by
    simp only [signBits,cutBits,numbered.symm_apply_apply,y,LowSigned.bits_read,sw,
      decide_eq_true hu,Bool.true_and,bit_eq]
  refine ⟨y,member,read,?_⟩
  intro w
  let z := LowSigned.orientation (key64 (row h)).val ^^^ y
  have active (v : Point) (hv : cutBits c v = true) :
      signBits z v = (X ∘ i) v + phase (t h) (d h + X (i hub)) v := by
    obtain ⟨u,rfl⟩ := numbered.surjective v
    unfold z
    rw [bits_xor,LowSigned.orientation_eq,read_pack]
    change _ = X (i (numbered u)) + (dot _ _ + _)
    by_cases hu : u ∈ free
    · rw [read u hu]
      unfold e offset phase
      generalize bitRepresentative _ _ = b
      have twice : b+b=0 := (by decide : ∀ a : Bit, a+a=0) b
      linear_combination (norm := abel) twice
    · have cross : cutMap i j X (numbered u) ≠ 0 := by
        rw [← eq, signBits, if_pos hv]
        decide
      have se := sign X u hu cross
      rw [← eq] at se
      have off : signBits y (numbered u) = 0 := by
        simp [signBits,cutBits,y,LowSigned.bits_read,sw,hu]
      rw [off, add_zero, agreement h u hu, se]
      change o h _ + (dot _ _ + _) = (o h _ + X (i hub)) + (dot _ _ + _)
      have twice : X (i hub)+X (i hub)=0 := (by decide : ∀ a : Bit, a+a=0) _
      linear_combination (norm := abel) -twice
  have cut : bits (cutMap i j X) = cutBits c := by
    rw [← eq]
    funext v
    simp only [bits,signBits]
    exact (by decide : ∀ a : Bool, decide ((if a then (1:Bit) else 0) ≠ 0) = a) _
  change signedScore w i j X = spreadBound w c z
  rw [signedScore, cut, ← spread_eq]
  have transform : signedCut (cutBits c) (signBits z) =
      GradientOrientation.act (phase (t h) (d h + X (i hub))) (signedCut (cutBits c) (X ∘ i)) := by
    funext v
    cases hit : cutBits c v
    · simp [signedCut,GradientOrientation.act,hit]
    · simp only [signedCut,GradientOrientation.act,hit,if_true,active v hit,GradientSwitch.character_add,mul_comm]
  rw [transform,affine_spread]

end Levine.RankSixSigned
