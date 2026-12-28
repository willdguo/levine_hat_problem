import Levine.MiddleRankIndex

/-! Join disjoint graph masks without reducing the imported chart proofs. -/
namespace Levine.CI
open MiddleRankIndex SpaceCensus PhysicalChartRanks

def Covers (r bits : ℕ) : Prop :=
  ∀ k : Fin (Archive.count r), bits.testBit k.val = true → Checked (Archive.basis r k.val)

theorem ofIndex {r bits : ℕ} (v : Verified r) (h : v.bits = bits) : Covers r bits := by
  rw [← h]
  exact v.sound

def combined (xs : List ℕ) : ℕ := xs.foldr (· ||| ·) 0

def rows (r m : ℕ) : ℕ := ((List.range (Archive.count r)).filter m.testBit).length

/-- The proofs in a segment refer to exactly the bits in its mask. -/
inductive Segments (r : ℕ) : List ℕ → Prop
  | nil : Segments r []
  | cons {m ms} : Covers r m → Segments r ms → Segments r (m :: ms)

theorem Segments.sound {r : ℕ} {ms : List ℕ} (proofs : Segments r ms) :
    Covers r (combined ms) := by
  induction proofs with
  | nil =>
    intro k h
    simp [combined] at h
  | @cons m ms hm _ ih =>
    intro k h
    change (m ||| combined ms).testBit k.val = true at h
    rw [Nat.testBit_or, Bool.or_eq_true] at h
    rcases h with left | right
    · exact hm k left
    · exact ih k right

/-- Both exact coverage and pairwise disjointness are checked in the kernel. -/
structure Partition (r target n : ℕ) (ms : List ℕ) : Prop where
  all : combined ms = target
  disjoint : ms.Pairwise (fun a b => (a &&& b) = 0)
  count : rows r target = n

theorem Partition.sound {r target n : ℕ} {ms : List ℕ}
    (p : Partition r target n ms) (proofs : Segments r ms) : Covers r target :=
  p.all ▸ proofs.sound

end Levine.CI
