import Levine.ChartWalshStar

/-! On an image of known dimension, append the corresponding vertex
tables to the ordinary price list. Either kind can appear in a packed
batch or at a leaf of the search tree. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star

open Sparse

open Anchor CutSpace Quotient QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks PhysicalCutMasks.Exterior LocalDoubleCut.Grid RankSeven
open ChartWalsh
open private force_eq sum_eq from Levine.ChartWalshSparse
open private lookupCost lookup_eq from Levine.RankFiveMass
open private reached from Levine.ChartWalshParallelSearch
open scoped Classical BigOperators

variable {r : ℕ}

structure Pool where
  entries : List (ℕ × Price)

def Pool.valid (r k : ℕ) (pool : Pool) :=
  pool.entries.all (fun z => z.2.check r k (r+4-z.1))

def Pool.extend (pool : Pool) (w : Plan) (p : FourSubspaces.Index) : Plan :=
  ⟨w.lower, w.prices ++ pool.entries.filterMap (fun z =>
    if (FourSubspaces.basis p).length = z.1 then some z.2.table else none)⟩

abbrev Bank := FourSubspaces.Index → (Σ d : ℕ, Option (Entry d))

def test (rot : List (Move (r+4))) (w : Plan) (pool : Pool) (guard : ℕ → ℕ → Bool) (g : Guide)
    (bank : Bank) (p : FourSubspaces.Index) :=
  Basic.test rot (pool.extend w p) guard g (fun _ => (bank p).2) p

/-- A separate proof on one image may use extra necessary conditions
on the actual graph, in addition to its cut space. -/
def Resolved (r k : ℕ) (w : Plan) (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) : Prop :=
  ∀ (n : ℕ) (i j : Point → Fin n), (∀ v, i v ≠ j v) → ArchivePhysical.IsOdd i j →
    LinearMap.range (projected i j) = decode (Archive.basis r k) →
    Module.finrank Bit (decode (Archive.basis r k)) = r →
    let T := Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
    PhysicalFourierBounds.Image T p →
    (∃ c ∈ w.prices, 0 ≤ ∑ x : T, profit c (encode x.val)) ∨
    ∃ a m, Represents r k m i j ∧ guard a m = true

theorem lower_of_fast {k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (hv : fastValid r k w = true) :
    (w.lower : ℤ) ≤ mass (decode (Archive.basis r k)) := by
  have bound := of_decide_eq_true (Bool.and_eq_true_iff.mp (valid_of_fast patterns hv)).1
  rw [lookup_eq, ← SpaceCensus.Packed.cost_value] at bound
  rw [PhysicalLeaderMass.packed_mass rank]
  exact_mod_cast bound

/-- A successful price rejects a high strategy on its physical cut space. -/
def Rejects (r k : ℕ) (w : Plan) (p : FourSubspaces.Index) : Prop :=
  ∀ {n : ℕ} {i j : Point → Fin n}, (∀ v, i v ≠ j v) → ArchivePhysical.IsOdd i j →
    LinearMap.range (projected i j) = decode (Archive.basis r k) →
    ∀ {f : FiniteGame.Word n → Four →ₗ[Bit] Bit}, GraphRelabel.High i j f →
    let T := Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
    PhysicalFourierBounds.Image T p →
    ∀ c ∈ w.prices, 0 ≤ ∑ x : T, profit c (encode x.val) → False

theorem rejects {k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (pool : Pool)
    (zero : cachedField (r:=r) k 0 = 0) (vg : pool.valid r k = true)
    (hv : fastValid r k w = true) (p : FourSubspaces.Index) :
    Rejects r k (pool.extend w p) p := by
  intro n i j distinct odd image f high T hp c mem paid
  have shapes := (Bool.and_eq_true_iff.mp (valid_of_fast patterns hv)).2
  have dim := Archive.dim_of_rank rank
  have ordinary (hc : c ∈ w.prices) : False :=
    rejects_of_sum image dim c _ (ChartPackedColumns.columns_read r k)
      (List.all_eq_true.mp shapes c hc) paid f high
  rcases List.mem_append.mp mem with hc|hc
  · exact ordinary hc
  obtain ⟨z,hz,he⟩ := List.mem_filterMap.mp hc
  split at he
  · rename_i eq
    obtain rfl := Option.some.inj he
    have dEq := rank_eq image dim hp
    rw [eq] at dEq
    exact Price.rejects patterns rank zero distinct odd image dEq z.2
      (List.all_eq_true.mp vg z hz) paid
  · contradiction

/-- The price or guard proof for a single syndrome image. -/
theorem checked_at {k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (pool : Pool) (guard : ℕ → ℕ → Bool) (g : Guide)
    (zero : cachedField (r:=r) k 0 = 0) (vg : pool.valid r k = true)
    (hv : fastValid r k w = true) (valid : Spaces.Safe r k guard)
    {rot : List (Move (r+4))} (ok : Rotates rot)
    (bank : Bank)
    {n : ℕ} {i j : Point → Fin n} (distinct : ∀ v, i v ≠ j v) (odd : ArchivePhysical.IsOdd i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    {f : FiniteGame.Word n → Four →ₗ[Bit] Bit} (high : GraphRelabel.High i j f)
    (p : FourSubspaces.Index) (hp : PhysicalFourierBounds.Image
      (Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) p)
    (admissible : allowed r w.lower (FourSubspaces.basis p).length = true)
    (ht : test rot w pool guard g bank p = true ∨
      Resolved r k (pool.extend w p) guard p) : VisibleCensus.Listed i j := by
  have dim := Archive.dim_of_rank rank
  let T := Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  have full := Ambient.covers i j image dim
  let plan := pool.extend w p
  have reject := rejects rank patterns w pool zero vg hv p distinct odd image high hp
  rcases ht with yes|other
  case inr =>
    rcases other n i j distinct odd image dim hp with ⟨c,mem,paid⟩|⟨a,m,rep,accepted⟩
    · exact (reject c mem paid).elim
    · exact valid i j distinct odd image dim a m rep accepted f high
  have h : Sparse.test rot plan guard g (fun _ => (bank p).2) p = true := by
    cases eq : (bank p).2 <;>
      simpa only [test, Basic.test, Sparse.test, eq, verify, inspect, Basic.reduced_eq patterns,
        plan] using yes
  cases eq : (bank p).2 with
  | some e =>
    simp only [Sparse.test,eq] at h
    rcases dichotomy ok patterns full hp e.scheme _ guard e.address h with
      ⟨c,mem,paid⟩ | ⟨a,b,repr,accepted⟩
    · obtain ⟨idx,_,entry⟩ := List.mem_filterMap.mp mem
      exact (reject c (List.mem_of_getElem? entry) paid).elim
    · exact valid i j distinct odd image dim a b repr accepted f high
  | none =>
    have same : plan.lower = w.lower := rfl
    simp only [Sparse.test,eq,Quick.test,same,admissible,Bool.not_true,Bool.false_or,Quick.walk_eq] at h
    obtain ⟨u,keep,idx,hu,hk,paid⟩ :=
      reached patterns plan (.spaces guard) g T full p hp r _ _ _ (initial T) (first T full) h
    unfold leaf at paid
    split at paid
    · unfold price at paid
      cases e : plan.prices[idx]? with
      | none => simp [e] at paid
      | some c =>
        simp only [e, Option.any_some, Bool.and_eq_true, decide_eq_true_eq, sum_eq,
          sumFloors_eq] at paid
        have total := PhysicalFourierBounds.nonnegative_on T full p hp
          (fun x => profit c (Quotient.encode x)) (lowerAt r c keep)
          (fun z => lowerAt_le paid.1 z.val (hk z)) paid.2
        exact (reject c (List.mem_of_getElem? e) total).elim
    · rw [Alternative.test, Bool.and_eq_true, force_eq] at paid
      exact valid i j distinct odd image dim _ _
        (represents_of_resolved patterns hp hu paid.1) paid.2 f high

theorem checked_of_alternatives {k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (pool : Pool) (guard : ℕ → ℕ → Bool) (g : Guide)
    (zero : cachedField (r:=r) k 0 = 0) (vg : pool.valid r k = true)
    (hv : fastValid r k w = true) (valid : Spaces.Safe r k guard)
    {rot : List (Move (r+4))} (ok : Rotates rot)
    (bank : Bank)
    (ht : ∀ p, test rot w pool guard g bank p = true ∨
      Resolved r k (pool.extend w p) guard p) :
    Checked (Archive.basis r k) := by
  intro n i j distinct odd image f high
  obtain ⟨p, hp, admissible⟩ := admissible_image distinct odd image (Archive.dim_of_rank rank) _
    (lower_of_fast rank patterns w hv) high
  exact checked_at rank patterns w pool guard g zero vg hv valid ok bank distinct odd image high
    p hp admissible (ht p)

theorem checked_of_tests {k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (pool : Pool) (guard : ℕ → ℕ → Bool) (g : Guide)
    (zero : cachedField (r:=r) k 0 = 0) (vg : pool.valid r k = true)
    (hv : fastValid r k w = true) (valid : Spaces.Safe r k guard)
    {rot : List (Move (r+4))} (ok : Rotates rot)
    (bank : Bank)
    (ht : ∀ p, test rot w pool guard g bank p = true) :
    Checked (Archive.basis r k) := by
  exact checked_of_alternatives rank patterns w pool guard g zero vg hv valid ok bank
    (fun p => Or.inl (ht p))

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star
