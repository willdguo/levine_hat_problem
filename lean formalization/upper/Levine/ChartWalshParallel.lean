import Levine.ChartWalshColumns
import Levine.RankSevenLiftBatch.Gain
import Levine.RankSevenLiftBatch.Sound

/-! Apply the seven parallel price fields to a quotient of any of the
middle ranks. The earlier packed search reads the constant coefficient
at address 2048. Equality at this one address is enough to use its
arithmetic with the shorter Walsh transforms. -/
namespace Levine.ChartWalshPrice.Parallel

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks.Exterior RankSeven ChartWalsh
open private lookupCost lookup_eq from Levine.RankFiveMass
open scoped BigOperators

structure Bank where
  words : LiftBatch.PriceBank
  model : Fin 7 → Certificate
  lower : Fin 7 → ℕ → ℤ

def Bank.Valid (r k : ℕ) (b : Bank) : Prop :=
  LiftBatch.Reads b.words b.lower ∧
  ∀ j, b.lower j 2048 = b.lower j (2^(r+4)) ∧
    cacheOK r (profit (b.model j)) (b.lower j) = true ∧
    shape r (Adaptive.fastColumn r k) (b.model j) = true

def paid (bs : List Bank) (p : FourSubspaces.Index) (path : List ℕ) :=
  bs.any fun b => LiftBatch.paid b.words p path

/-- A single test of the last n directions covers all their combinations.
The bank paying a prefix can vary across the search. -/
def run (bs : List Bank) (p : FourSubspaces.Index) (n : ℕ) : ℕ → List ℕ → Bool
  | 0, path => paid bs p path || bs.any fun b => LiftBatch.test b.words p n path
  | m+1, path => paid bs p path || (choices p).all (fun a => run bs p n m (a::path))

private theorem of_bank (bs : List Bank) (b : Bank) (hb : b ∈ bs) (p : FourSubspaces.Index)
    (n : ℕ) (path : List ℕ) (ok : visit p (LiftBatch.paid b.words p) n path = true) :
    visit p (paid bs p) n path = true := by
  have lift (q : List ℕ) (h : LiftBatch.paid b.words p q = true) : paid bs p q = true :=
    List.any_eq_true.mpr ⟨b,hb,h⟩
  induction n generalizing path with
  | zero => exact lift path ok
  | succ n ih =>
    rw [visit, Bool.or_eq_true] at ok ⊢
    exact ok.imp (lift path) (fun h => List.all_eq_true.mpr fun a ha =>
      ih _ (List.all_eq_true.mp h a ha))

theorem visit_of_run (bs : List Bank) (p : FourSubspaces.Index)
    (n m : ℕ) (path : List ℕ) (ok : run bs p n m path = true) :
    visit p (paid bs p) (n+m) path = true := by
  induction m generalizing path with
  | zero =>
    rcases Bool.or_eq_true_iff.mp ok with early | last
    · cases n <;> simp [visit, early]
    obtain ⟨b,hb,good⟩ := List.any_eq_true.mp last
    exact of_bank bs b hb p n path (LiftBatch.visit_of_check b.words p n 0 path good)
  | succ m ih =>
    rw [run, Bool.or_eq_true] at ok
    rw [Nat.add_succ, visit, Bool.or_eq_true]
    exact ok.imp_right (fun h => List.all_eq_true.mpr fun a ha =>
      ih _ (List.all_eq_true.mp h a ha))

def test (r cost : ℕ) (bs : List Bank) (p : FourSubspaces.Index) (n : ℕ) :=
  !allowed r cost (FourSubspaces.basis p).length ||
    (decide (n ≤ r) && run bs p n (r-n) [])

theorem checked {r k cost : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Adaptive.Patterns r)
    (floor : cost ≤ lookupCost (Archive.basis r k) 0)
    (bs : List Bank) (valid : ∀ b ∈ bs, b.Valid r k)
    (search : ∀ p, ∃ n, test r cost bs p n = true) :
    Checked (Archive.basis r k) := by
  rw [lookup_eq, ← SpaceCensus.Packed.cost_value] at floor
  have hl : (cost : ℤ) ≤ mass (decode (Archive.basis r k)) := by
    rw [PhysicalLeaderMass.packed_mass rank]
    exact_mod_cast floor
  intro n i j distinct odd image f high
  have dim := Archive.dim_of_rank rank
  obtain ⟨p, hp, admissible⟩ := admissible_image distinct odd image dim _ hl high
  obtain ⟨d,ok⟩ := search p
  simp only [test, admissible, Bool.not_true, Bool.false_or, Bool.and_eq_true,
    decide_eq_true_eq] at ok
  have visited := visit_of_run bs p d (r-d) [] ok.2
  rw [Nat.add_sub_of_le ok.1] at visited
  let T := Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  have full := Ambient.covers i j image dim
  let fits := fun path => Matches T path ∧ path.length ≤ r
  obtain ⟨path, ⟨hit,len⟩,good⟩ := visit_sound r p (paid bs p) fits
    ⟨empty_matches T, Nat.zero_le _⟩ (fun q h lt => by
      obtain ⟨a,mem,next⟩ := extend T full p hp q h.1 lt
      exact ⟨a,mem,next,lt⟩) visited
  obtain ⟨b,hb,pass⟩ := List.any_eq_true.mp good
  obtain ⟨reads, each⟩ := valid b hb
  obtain ⟨a,enough⟩ := LiftBatch.exists_paid b.words b.lower reads p path pass
  obtain ⟨dc,cache,price⟩ := each a
  have changeRank (s : Fin 16) : cachedFloor 7 (b.lower a) path s =
      cachedFloor r (b.lower a) path s := by
    by_cases hz : s = 0
    · exact (if_pos hz).trans (dc.trans (if_pos hz).symm)
    · simp only [cachedFloor, if_neg hz]
  simp only [changeRank] at enough
  have total := nonnegative_at T full p hp path hit (profit (b.model a))
    (enough.trans (Finset.sum_le_sum (fun s _ => cached_le cache path len s)))
  rw [Adaptive.fastColumn_eq patterns] at price
  exact (rejects_of_sum image dim (b.model a) _ (ChartPackedColumns.columns_read r k)
    price total f high).elim

end Levine.ChartWalshPrice.Parallel
