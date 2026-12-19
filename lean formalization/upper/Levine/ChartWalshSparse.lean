import Levine.ChartWalshGuide

/-! A branch uses only the labels in its image. Read those labels from
a fixed list and normalize each integer address before consulting the
Walsh table. Different branches can then share a single table entry. -/
namespace Levine.ChartWalshPrice.Adaptive

open ChartWalsh PhysicalCutMasks.Exterior

namespace Sparse

private def force {α : Type} (n : ℕ) (f : ℕ → α) : α :=
  match n with
  | 0 => f 0
  | m+1 => f (m+1)

@[simp] private theorem force_eq {α : Type} (n : ℕ) (f : ℕ → α) :
    force n f = f n := by cases n <;> rfl

private def labels (p : FourSubspaces.Index) :=
  (List.finRange 16).filter (FourSubspaces.has p)

private def add (v : Fin 16 → ℤ) : List (Fin 16) → ℤ
  | [] => 0
  | s :: ss => v s + add v ss

private theorem add_filter (v : Fin 16 → ℤ) (p : FourSubspaces.Index)
    (xs : List (Fin 16)) :
    add v (xs.filter (FourSubspaces.has p)) =
      (xs.map fun s => if FourSubspaces.has p s then v s else 0).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases h : FourSubspaces.has p x <;> simp [h, add, ih]

private theorem sum_eq (v : Fin 16 → ℤ) (p : FourSubspaces.Index) :
    add v (labels p) = sumFloors v p := by
  rw [labels, add_filter, sumFloors, List.ofFn_eq_map]

private def value (r : ℕ) (c : Certificate) (d : ℕ) (path : List ℕ) (s : Fin 16) :=
  if s = 0 then entry (r+4) (ChartWalsh.spectrum r (profit c)) 0 else
    force (prefixCode s path) fun w =>
      bucket (r+4) (ChartWalsh.spectrum r (profit c)) d w

def payment (r : ℕ) (w : Plan) (p : FourSubspaces.Index) (path : List ℕ) (i : ℕ) :=
  w.prices[i]?.any fun c =>
    force (4+path.length) fun d => decide (0 ≤ add (value r c d path) (labels p))

theorem payment_eq (r : ℕ) (w : Plan) (p : FourSubspaces.Index) (path : List ℕ) (i : ℕ) :
    payment r w p path i = payOne r w p path i := by
  have eq (c : Certificate) :
      value r c (4+path.length) path = floorAt r (ChartWalsh.spectrum r (profit c)) path := by
    funext s
    simp only [value, force_eq, floorAt]
  simp only [payment, force_eq, payOne, eq, sum_eq]

def search (r : ℕ) (w : Plan) (g : Guide) (p : FourSubspaces.Index) :
    ℕ → List ℕ → ℕ → Bool
  | 0, path, i => force (readGuide g i) (payment r w p path)
  | n+1, path, i =>
    force (readGuide g i) fun j =>
      if j < 67 then payment r w p path j else
        (choices p).all fun a => search r w g p n (a :: path) (j + (choices p).idxOf a)

private theorem search_eq (r : ℕ) (w : Plan) (g : Guide) (p : FourSubspaces.Index)
    (n : ℕ) (path : List ℕ) (i : ℕ) :
    search r w g p n path i = walk r w g p n path i := by
  induction n generalizing path i with
  | zero => simp only [search, force_eq, walk, payment_eq]
  | succ n ih => simp only [search, force_eq, walk, payment_eq, ih]

def check (r : ℕ) (w : Plan) (g : Guide) :=
  (List.finRange 67).all fun p =>
    !allowed r w.lower (FourSubspaces.basis p).length || search r w g p r [] p.val

theorem checked {r : ℕ} {w : Plan} {g : Guide} (h : check r w g = true) :
    complete r w = true := by
  apply complete_of_guided (g := g)
  simpa only [check, search_eq, guided] using h

end Sparse
end Levine.ChartWalshPrice.Adaptive
