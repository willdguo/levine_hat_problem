import Levine.BookFastSeatings

namespace Levine.BookPair.Seatings

def extendDistinct {p} (xs : List (Option (Fin p))) (w : List (Option (Fin p))) :=
  (xs.filter (fun x => match x with | none => true | some i => !w.contains (some i))).map (fun x => x::w)

private theorem extend_filter {p} (xs : List (Option (Fin p))) (w : List (Option (Fin p))) :
    (xs.map (fun x => x::w)).filter distinct = (if distinct w then extendDistinct xs w else []) := by
  induction xs with
  | nil => simp [extendDistinct]
  | cons x xs ih =>
    cases x with
    | none =>
      by_cases ok : distinct w=true <;> simp [distinct,extendDistinct,ok,extendDistinct] at ih ⊢ <;> exact ih
    | some j =>
      by_cases ok : distinct w=true <;> by_cases mem : some j∈w <;>
        simp [distinct,extendDistinct,ok,mem] at ih ⊢ <;> exact ih

private theorem flat_filter {p} (xs : List (Option (Fin p))) (ws : List (List (Option (Fin p)))) :
    (ws.flatMap (fun w => xs.map (fun x => x::w))).filter distinct =
      (ws.filter distinct).flatMap (extendDistinct xs) := by
  induction ws with
  | nil => rfl
  | cons w ws ih =>
    by_cases h : distinct w=true <;> simp [List.filter_append,extend_filter,ih,h]

def distinctSections {p} : List (List (Option (Fin p))) → List (List (Option (Fin p)))
  | [] => [[]]
  | xs::rest => (distinctSections rest).flatMap (extendDistinct xs)

theorem distinctSections_eq {p} (xs : List (List (Option (Fin p)))) :
    distinctSections xs=xs.sections.filter distinct := by
  induction xs with
  | nil => rfl
  | cons x xs ih => rw [distinctSections,List.sections,flat_filter,ih]

def pruned (p q k : ℕ) (h : k≤p) := distinctSections (List.ofFn (choices (q:=q) k h))

theorem pruned_eq (p q k : ℕ) (h : k≤p) : pruned p q k h=fastAll p q k h :=
  distinctSections_eq _

end Levine.BookPair.Seatings
