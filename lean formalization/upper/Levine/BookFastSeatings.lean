import Levine.BookSeatings

namespace Levine.BookPair.Seatings

/-- A fresh hat may be requested any number of times. An actual hat
of the left chart can be named by at most one right vertex. -/
def distinct {p : ℕ} : List (Option (Fin p)) → Bool
  | [] => true
  | none::w => distinct w
  | some i::w => !(w.contains (some i)) && distinct w

private theorem distinct_of_pairwise {p} {w : List (Option (Fin p))}
    (h : w.Pairwise (fun a b => a=none ∨ a≠b)) : distinct w=true := by
  induction w with
  | nil => rfl
  | cons x w ih =>
    obtain ⟨first,rest⟩ := List.pairwise_cons.mp h
    cases x with
    | none => exact ih rest
    | some i =>
      have missing : some i∉w := by
        intro mem
        simpa using first (some i) mem
      simp [distinct,missing,ih rest]

def fastAll (p q k : ℕ) (hp : k≤p) : List (List (Option (Fin p))) :=
  ((List.ofFn (choices (q:=q) k hp)).sections).filter distinct

theorem retained {p q k} {hp : k≤p} {w : List (Option (Fin p))} (h : w∈all p q k hp) :
    w∈fastAll p q k hp := by
  obtain ⟨sections,valid⟩ := List.mem_filter.mp h
  obtain ⟨len,_⟩ := List.forall₂_iff_get.mp (List.mem_sections.mp sections)
  simp only [List.length_ofFn] at len
  refine List.mem_filter.mpr ⟨sections,distinct_of_pairwise (List.pairwise_iff_getElem.mpr ?_)⟩
  intro i j hi hj lt
  cases one : w[i] with
  | none => exact Or.inl rfl
  | some z =>
    right
    intro same
    have x : decode q w ⟨i,by omega⟩=some z := by simpa [decode,hi] using one
    have y : decode q w ⟨j,by omega⟩=some z := by simpa [decode,hj] using same.symm
    have eq := congrArg Fin.val ((of_decide_eq_true valid) _ _ z x y)
    exact (Nat.ne_of_lt lt) (show i=j from eq)

end Levine.BookPair.Seatings
