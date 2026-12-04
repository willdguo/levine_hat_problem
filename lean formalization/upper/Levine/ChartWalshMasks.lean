import Levine.ChartWalshBranch
import Levine.PhysicalCutEdgeColumns

/-! At full depth a branch determines every annihilating equation and
therefore the exact cut space on which geometric and price tests may run. -/
namespace Levine.ChartWalsh
open Anchor Quotient QuotientBridge RankSeven RankSeven.Ambient RankEight.Fourier
open PhysicalCutMasks GraphicMinor.Codes

def normals (r : ℕ) (ss : List (Fin 16)) (path : List ℕ) : List (Cells r) :=
  ss.map (fun s => fromNat (r+4) (prefixCode s path))

def intersectWords (r : ℕ) (normal : Cells r → ℕ) : List (Cells r) → ℕ
  | [] => 2^(2^(r+4))-1
  | a::as => normal a &&& intersectWords r normal as

private theorem intersection_read {r : ℕ} (normal : Cells r → ℕ) (as : List (Cells r)) (x : Cells r) :
    (intersectWords r normal as).testBit x.val = true ↔ ∀ a ∈ as, (normal a).testBit x.val = true := by
  induction as with
  | nil => simp [intersectWords, Nat.testBit_two_pow_sub_one, x.isLt]
  | cons a as ih => simp [intersectWords, Nat.testBit_and, ih]

def leafMask (r : ℕ) (normal : Cells r → ℕ) (p : FourSubspaces.Index) (path : List ℕ) :=
  intersectWords r normal (normals r ((List.finRange 16).filter (FourSubspaces.has p)) path)

theorem leaf_represents {r k n : ℕ} (i j : CutSpace.Point → Fin n)
    (normal : Cells r → ℕ) (good : NormalReads normal) (p : FourSubspaces.Index)
    (image : PhysicalFourierBounds.Image (physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) p)
    (path : List ℕ) (full : path.length = r)
    (fit : Matches (physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) path) :
    Represents r k (leafMask r normal p path) i j := by
  classical
  let T := physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  have equation (z : orthogonal T) :
      fromNat (r+4) (prefixCode (syndrome (r:=r) z.val) path) = word z.val := by
    have h := fit z
    rw [full, Nat.add_comm 4 r, ← word_val, Nat.mod_eq_of_lt (word z.val).isLt] at h
    rw [← h]
    exact Fin.ext (Nat.mod_eq_of_lt (word z.val).isLt)
  intro x
  change (intersectWords r normal _).testBit x.val = true ↔ vector x ∈ T
  rw [intersection_read]
  constructor
  · intro reads
    apply (Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff T (vector x)).mp
    intro φ hφ
    let z := dual.symm φ
    have eq : pairing z = φ := dual.apply_symm_apply φ
    have hz : z ∈ orthogonal T := by change pairing z ∈ T.dualAnnihilator; rwa [eq]
    let u : orthogonal T := ⟨z,hz⟩
    have mem : syndrome (r:=r) u.val ∈ Spectrum.syndromes p :=
      image ▸ Finset.mem_image.mpr ⟨u, Finset.mem_univ _, rfl⟩
    have listed := List.mem_filter.mpr ⟨List.mem_finRange _, (Finset.mem_filter.mp mem).2⟩
    have h := reads _ (List.mem_map.mpr ⟨_, listed, rfl⟩)
    rw [equation u, good, decide_eq_true_eq, vector_word] at h
    exact eq ▸ h
  · intro inside a member
    obtain ⟨s, hs, rfl⟩ := List.mem_map.mp member
    obtain ⟨_,tag⟩ := List.mem_filter.mp hs
    have mem : s ∈ Spectrum.syndromes p := Finset.mem_filter.mpr ⟨Finset.mem_univ _,tag⟩
    rw [← image] at mem
    obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp mem
    rw [equation z, good, vector_word, decide_eq_true_eq]
    exact (mem_orthogonal T z.val).mp z.property (vector x) inside

end Levine.ChartWalsh
