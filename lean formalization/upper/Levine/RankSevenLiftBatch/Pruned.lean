import Levine.RankSevenLiftBatch.Blocks

/-! An entire prefix may be discharged by a lower bound before forming
the 4,096 packed scores. This also works when some of the other prefixes
have individual exceptions. -/
namespace Levine.RankSeven.LiftBatch.Exceptions
open ChartWalsh

def pruned (bank : PriceBank) (p : FourSubspaces.Index) (xs : Index)
    (n : ℕ) (path : List ℕ) : Bool :=
  test p 0 (sumBlock bank p 0 path) [] ||
    (test p n (sumBlock bank p n path) [] || numerical bank p xs n path)

theorem split_pruned (bank : PriceBank) (p : FourSubspaces.Index) (xs : Index)
    (other : List ℕ → Bool) (n m : ℕ) (path : List ℕ)
    (prices : blocks p (pruned bank p xs n) m path = true)
    (rest : blocks p (residual p xs other n) m path = true) :
    visit p (accept bank p other) (n+m) path = true := by
  induction m generalizing path with
  | zero =>
    rw [blocks, pruned, Bool.or_eq_true] at prices
    rcases prices with paid | detailed
    · rw [sumBlock_eq] at paid
      have early := visit_of_test bank p other 0 path [] paid rfl
      rw [visit] at early
      rw [Nat.add_zero]
      cases n with
      | zero => exact early
      | succ _ =>
        rw [visit, Bool.or_eq_true]
        exact .inl early
    · rcases Bool.or_eq_true_iff.mp detailed with complete | partialOK
      · rw [sumBlock_eq] at complete
        exact visit_of_test bank p other n path [] complete rfl
      · rw [numerical, sumBlock_eq] at partialOK
        exact visit_of_test bank p other n path _ partialOK rest
  | succ m ih =>
    rw [blocks] at prices rest
    rw [Nat.add_succ, visit, Bool.or_eq_true]
    exact .inr (List.all_eq_true.mpr fun a ha =>
      ih _ (List.all_eq_true.mp prices a ha) (List.all_eq_true.mp rest a ha))

end Levine.RankSeven.LiftBatch.Exceptions
