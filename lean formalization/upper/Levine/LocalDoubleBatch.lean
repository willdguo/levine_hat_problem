import Levine.LocalDoubleMinors

/-! A row may use hundreds of graphic minors or dozens of distinct
vertex prices. Split the validation of its receipt into separate kernel
reductions. All indices into the two lists retain their order. -/
namespace Levine.LocalDoubleCut.Fast

def merge {r : ℕ} (u v : Receipt r) : Receipt r :=
  ⟨u.prices ++ v.prices, u.minors ++ v.minors⟩

theorem precheck_merge {r L k : ℕ} {u v : Receipt r}
    (left : precheck L k u = true) (right : precheck L k v = true) :
    precheck L k (merge u v) = true := by
  simp only [precheck, merge, List.all_append, Bool.and_eq_true] at left right ⊢
  exact ⟨⟨left.1.1, left.1.2, right.1.2⟩, left.2, right.2⟩

end Levine.LocalDoubleCut.Fast
