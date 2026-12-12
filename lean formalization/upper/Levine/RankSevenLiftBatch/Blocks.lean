import Levine.RankSevenLiftBatch.Exceptions
import Levine.RankSevenLiftBatch.Fast
import Levine.RankSevenLiftBatch.Full

/-! Each block has two independent obligations. The packed comparison
shows that every unlisted extension pays, and the remaining test checks
every listed extension on its decoded path. -/
namespace Levine.RankSeven.LiftBatch
open ChartWalsh
open Fifteen (bias meter members ones address)
open private column_eq from Levine.RankSevenLiftBatch.Fast
open private pick pick_eq from Levine.RankSevenLiftBatch.Full

def sumBlock (bank : PriceBank) (p : FourSubspaces.Index) (n : ℕ) (path : List ℕ) :=
  let cs := choices p
  let xs := members p
  let biasWord := repeatWord cs ((meter-xs.length*bias)*ones) n
  match path, n with
  | [a,b,c], 4 => (xs.map (fun s => column bank cs s a b c)).sum + biasWord
  | [a,b,c,d], n =>
    (xs.map (fun s => pick s a b c d (fun t => stripe bank cs s n 256 (s.val+t)))).sum + biasWord
  | _, _ => total bank p n path

theorem sumBlock_eq (bank : PriceBank) (p : FourSubspaces.Index) (n : ℕ) (path : List ℕ) :
    sumBlock bank p n path = total bank p n path := by
  unfold sumBlock
  dsimp only
  split
  · simp only [column_eq, total, List.length_cons, List.length_nil]
    all_goals rfl
  · simp only [pick_eq, total, List.length_cons, List.length_nil]
    all_goals rfl
  · rfl

namespace Exceptions

abbrev Index := List ℕ → List ℕ

def numerical (bank : PriceBank) (p : FourSubspaces.Index) (exceptions : Index)
    (n : ℕ) (path : List ℕ) : Bool :=
  test p n (sumBlock bank p n path) (exceptions path)

def residual (p : FourSubspaces.Index) (exceptions : Index)
    (other : List ℕ → Bool) (n : ℕ) (path : List ℕ) :=
  (exceptions path).all fun i => other (follow (choices p) n i path)

def blocks (p : FourSubspaces.Index) (check : List ℕ → Bool) : ℕ → List ℕ → Bool
  | 0, path => check path
  | n+1, path => (choices p).all fun a => blocks p check n (a::path)

theorem split_blocks (bank : PriceBank) (p : FourSubspaces.Index) (exceptions : Index)
    (other : List ℕ → Bool) (n m : ℕ) (path : List ℕ)
    (prices : blocks p (numerical bank p exceptions n) m path = true)
    (remaining : blocks p (residual p exceptions other n) m path = true) :
    visit p (accept bank p other) (n+m) path = true := by
  induction m generalizing path with
  | zero =>
    rw [blocks, numerical, sumBlock_eq] at prices
    exact visit_of_test bank p other n path _ prices remaining
  | succ m ih =>
    rw [blocks] at prices remaining
    rw [Nat.add_succ, visit, Bool.or_eq_true]
    exact .inr (List.all_eq_true.mpr fun a ha =>
      ih _ (List.all_eq_true.mp prices a ha) (List.all_eq_true.mp remaining a ha))

end Exceptions
end Levine.RankSeven.LiftBatch
