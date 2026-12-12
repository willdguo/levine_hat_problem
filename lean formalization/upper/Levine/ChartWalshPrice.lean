import Levine.ChartWalsh
import Levine.PhysicalFourierBounds
import Levine.PhysicalMaskRanks
import Levine.PhysicalExteriorCertificates
import Levine.PhysicalCutMaskCoordinates

/-! A price can pay for every cut space with the same simplex restriction
of its annihilator. Each nonzero restriction occurs once at most. -/
namespace Levine.ChartWalshPrice
open Anchor CutSpace FiniteGame Quotient QuotientBridge SpaceCensus
open RankSeven RankSeven.Ambient RankEight.Fourier PhysicalCutMasks
open PhysicalCutMasks.Exterior SevenProduct
open GraphicMinor.Codes (word vector)
open private axes_read from Levine.PhysicalCutMaskCoordinates
open private memberEquiv from Levine.PhysicalCutMaskPrice
open private total_members from Levine.PhysicalCutMaskBatch
open private image_exists from Levine.PhysicalFourierBounds
open private high_allowed from Levine.PhysicalMaskRanks
open scoped BigOperators Classical

def profit (c : Certificate) (u : ℕ) : ℤ := 16 * (c.mass : ℤ) - 5 * Packed.digit c.upper u

def allowed (r lower dim : ℕ) : Bool :=
  PhysicalMaskRanks.allowed r lower (r+4-dim) &&
    (dim != 0 || decide (14*lower < 48*2^r))

private theorem syndrome_code {r : ℕ} (z : Cube (r+4)) :
    encode z % 16 = (syndrome (r:=r) z).val := by
  have h := congrArg fourCode (axes_read (word z))
  rw [code_point, GraphicMinor.Codes.vector_word] at h
  simpa only [axes, word_val, syndrome] using congrArg Fin.val h

private theorem floors (r : ℕ) (c : Certificate) :
    PhysicalFourierBounds.Lower (r:=r) (fun x => profit c (encode x))
      (ChartWalsh.floor r (ChartWalsh.spectrum r (profit c))) := by
  exact ⟨ChartWalsh.floor_zero r _, fun z hz =>
    ChartWalsh.floor_le r _ _ hz z (syndrome_code z)⟩

private theorem syndrome_card (p : FourSubspaces.Index) :
    (Spectrum.syndromes p).card = 2^(FourSubspaces.basis p).length := by
  revert p
  decide +kernel

theorem admissible_image {n r k : ℕ} {i j : Point → Fin n}
    (distinct : ∀ v, i v ≠ j v) (odd : ArchivePhysical.IsOdd i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (lower : ℕ) (cost : (lower : ℤ) ≤ mass (decode (Archive.basis r k)))
    {f : Word n → Four →ₗ[Bit] Bit} (high : GraphRelabel.High i j f) :
    ∃ p, PhysicalFourierBounds.Image
      (physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) p ∧
      allowed r lower (FourSubspaces.basis p).length = true := by
  classical
  let S := LinearMap.range (cutMap i j)
  let T := physicalSpace (r:=r) (k:=k) S
  obtain ⟨p,hp⟩ := image_exists T
  refine ⟨p,hp,?_⟩
  let d := (FourSubspaces.basis p).length
  let a := Module.finrank Bit S
  have cardinal := PhysicalFourierBounds.card T (covers i j image rank) p hp
  have count : Fintype.card T = 2^a := by
    rw [Fintype.card_congr (Spectrum.charts i j image rank).toEquiv,
      Module.card_eq_pow_finrank (K:=Bit), show Fintype.card Bit = 2 by decide]
  rw [count, syndrome_card, ← pow_add] at cardinal
  have dimensions : d + a = r+4 := Nat.pow_right_injective (a:=2) (by decide) cardinal
  have distance := high_allowed i j distinct odd image rank lower cost f high
  have pass : PhysicalMaskRanks.allowed r lower (r+4-d) = true := by
    rwa [show r+4-d = a by omega]
  unfold allowed
  rw [pass, Bool.true_and]
  by_cases full : d = 0
  · have eq : a = r+4 := by omega
    have h := FullCutMass.strict_full i j f image rank eq (FullCutCharts.high_total high)
    have lo : 14*(lower : ℤ) < 48*((2^r : ℕ) : ℤ) := by linarith only [cost,h]
    have lt : 14*lower < 48*2^r := by exact_mod_cast lo
    simp [lt]
  · simp [d] at full
    simp [full]

def shape (r : ℕ) (columns : Fin 15 → ℤ) (c : Certificate) :=
  decide (0 < c.mass) && decide (15*c.mass < Packed.marker) &&
    decide (c.upper < Packed.wordBase^(2^(r+4))) &&
    ((c.upper &&& Packed.guard (2^(r+4))) == 0) && check (r:=r) c.edge columns c.upper

/-- A nonnegative sum on the physical cut space pays for all ambient rules. -/
theorem rejects_of_sum {r k n : ℕ} {i j : Point → Fin n}
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (c : Certificate) (columns : Fin 15 → ℤ)
    (read : ∀ e, columns e = Packed.vector (fun x : Cells r => indicator ((field k x).testBit e.val)))
    (ok : shape r columns c = true)
    (nonnegative : 0 ≤ ∑ x : physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j)), profit c (encode x.val))
    (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f := by
  classical
  let T := physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  obtain ⟨_,m,_,hm⟩ := PhysicalCutMasks.actual i j (direct r) (direct_columns r) image rank
  have sum_eq := Equiv.sum_comp (memberEquiv hm) (fun x : T => profit c (encode x.val))
  have word_eq (x : Members r m) : encode ((memberEquiv hm x).val) = x.val.val := by
    change encode (vector x.val) = x.val.val
    rw [← word_val, GraphicMinor.Codes.word_vector]
  simp only [word_eq] at sum_eq
  have gain : 0 ≤ c.gain (r:=r) m := by
    rw [← sum_eq, ← total_members m (fun x : Cells r => profit c x.val)] at nonnegative
    unfold Certificate.gain
    rw [List.sum_ofFn]
    refine nonnegative.trans_eq ?_
    unfold total
    apply Finset.sum_congr rfl
    intro x _
    cases h : m.testBit x.val <;> simp [Certificate.top,profit,switch,h]
  exact c.rejects hm image rank (field k) (field_read k) columns read
    (Bool.and_eq_true_iff.mpr ⟨ok, decide_eq_true gain⟩) f

/-- A single price covers every physical cut space with this syndrome image. -/
theorem rejects {r k n : ℕ} {i j : Point → Fin n}
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (p : FourSubspaces.Index) (hp : PhysicalFourierBounds.Image
      (physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) p)
    (c : Certificate) (columns : Fin 15 → ℤ)
    (read : ∀ e, columns e = Packed.vector (fun x : Cells r => indicator ((field k x).testBit e.val)))
    (ok : shape r columns c = true)
    (paid : 0 ≤ ∑ s ∈ Spectrum.syndromes p, ChartWalsh.floor r (ChartWalsh.spectrum r (profit c)) s)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f := by
  classical
  let T := physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  have nonnegative := PhysicalFourierBounds.nonnegative T (covers i j image rank) p hp
    _ _ (floors r c) paid
  exact rejects_of_sum image rank c columns read ok nonnegative f

end Levine.ChartWalshPrice
