import Levine.RankSevenCoreStars

/-! Read an unoriented incidence list once. Every coloring induces a pair
of masks, one for the active edges and one for the color of the first
endpoint in the list. One fixed reversal mask then recovers the colors
of the actual first endpoints on all active edges, for all colorings. -/
namespace Levine.SignedCorePrice

open Anchor CutSpace FiniteGame GraphReduction QuotientBridge RankSeven.Cores

abbrev State := ℕ × ℕ

def step (tag : ℕ) (bit : Bool) (s : State) : State :=
  (if bit then s.1 ^^^ tag else s.1,
    if bit then s.2 ||| tag else s.2 ^^^ (s.2 &&& tag))

def states : List ℕ → List State
  | [] => [(0,0)]
  | t::ts =>
    let rest := states ts
    rest.map (step t false) ++ rest.map (step t true)

variable {n : ℕ} (i j : Point → Fin n) (loc : Fin 15 → Point)

def tag (k : Fin n) := tagAt loc (cutMap i j (vertex k))

private def trace (x : Word n) : List (Fin n) → State
  | [] => (0,0)
  | k::ks => step (tag i j loc k) (x k) (trace x ks)

private theorem occurs (x : Word n) (ks : List (Fin n)) :
    trace i j loc x ks ∈ states (ks.map (tag i j loc)) := by
  induction ks with
  | nil => simp [trace,states]
  | cons k ks ih =>
    rw [trace,List.map_cons,states,List.mem_append]
    cases x k
    · exact Or.inl (List.mem_map_of_mem ih)
    · exact Or.inr (List.mem_map_of_mem ih)

private def swapped (p q : Fin n) : List (Fin n) → Bool
  | [] => false
  | k::ks => if k = p then false else if k = q then true else swapped p q ks

private theorem cut_bit (x : Word n) (s : Fin 15) (ks : List (Fin n)) (nd : ks.Nodup) :
    (trace i j loc x ks).1.testBit s.val =
      ((decide (i (loc s) ∈ ks) && x (i (loc s))) !=
       (decide (j (loc s) ∈ ks) && x (j (loc s)))) := by
  induction ks with
  | nil => simp [trace]
  | cons k ks ih =>
    obtain ⟨fresh,nd⟩ := List.nodup_cons.mp nd
    have h := at_vertex i j loc k s
    change (tag i j loc k).testBit s.val = _ at h
    simp only [trace,step,apply_ite (fun z : ℕ => z.testBit s.val),Nat.testBit_xor,ih nd,h,
      List.mem_cons]
    by_cases a : k = i (loc s) <;> by_cases b : k = j (loc s)
    · have e : i (loc s) = j (loc s) := a.symm.trans b
      subst k
      simp [e]
    · subst k
      cases x (i (loc s)) <;> simp [fresh, b, Ne.symm b]
    · subst k
      cases x (j (loc s)) <;> simp [fresh, a, Ne.symm a]
    · simp [a,b,Ne.symm a,Ne.symm b]

private theorem head_bit (distinct : ∀ v, i v ≠ j v) (x : Word n) (s : Fin 15)
    (ks : List (Fin n)) (hi : i (loc s) ∈ ks) (hj : j (loc s) ∈ ks) :
    (trace i j loc x ks).2.testBit s.val =
      if swapped (i (loc s)) (j (loc s)) ks then x (j (loc s)) else x (i (loc s)) := by
  induction ks with
  | nil => simp at hi
  | cons k ks ih =>
    have h := at_vertex i j loc k s
    change (tag i j loc k).testBit s.val = _ at h
    simp only [trace,step,swapped,apply_ite (fun z : ℕ => z.testBit s.val),
      Nat.testBit_xor,Nat.testBit_or,Nat.testBit_and,h]
    by_cases a : k = i (loc s)
    · subst k
      cases x (i (loc s)) <;> simp [distinct _]
    by_cases b : k = j (loc s)
    · subst k
      cases x (j (loc s)) <;> simp [a]
    · have eq := ih ((List.mem_cons.mp hi).resolve_left (Ne.symm a))
        ((List.mem_cons.mp hj).resolve_left (Ne.symm b))
      simp [a,b,eq]

/-- All nine distinguished edges are kept, even if two have the same endpoints. -/
def core (e : Point → Bool) : ℕ :=
  (tagAt loc (fun v => if e v then 1 else 0)) % 2^9

theorem core_bit (e : Point → Bool) (s : Fin 15) (hs : s.val < 9) :
    (core loc e).testBit s.val = e (loc s) := by
  simp only [core, Nat.testBit_mod_two_pow, hs, decide_true, Bool.true_and, tagAt, encode_testBit]
  cases e (loc s) <;> decide

theorem realization (distinct : ∀ v, i v ≠ j v) (ks : List (Fin n)) (nd : ks.Nodup)
    (endpoints : ∀ s, i (loc s) ∈ ks ∧ j (loc s) ∈ ks) :
    ∃ z < 2^9, ∀ x : Word n, ∃ u ∈ states (ks.map (tag i j loc)),
      u.1 % 2^9 = core loc (active i j x) ∧
      ∀ s : Fin 15, s.val < 9 → active i j x (loc s) = true →
        (u.2 ^^^ z).testBit s.val = x (i (loc s)) := by
  let e := fun v => swapped (i v) (j v) ks
  refine ⟨core loc e, Nat.mod_lt _ (by decide), fun x =>
    ⟨trace i j loc x ks, occurs i j loc x ks, ?_, ?_⟩⟩
  · apply Nat.eq_of_testBit_eq
    intro l
    by_cases h : l < 9
    · let s : Fin 15 := ⟨l,by omega⟩
      have hs : s.val < 9 := h
      rw [Nat.testBit_mod_two_pow, core_bit loc _ s hs]
      simpa [h, (endpoints s).1, (endpoints s).2,active] using cut_bit i j loc x s ks nd
    · rw [core, Nat.testBit_mod_two_pow, Nat.testBit_mod_two_pow]
      simp [h]
  · intro s hs crossed
    rw [Nat.testBit_xor, core_bit loc e s hs,
      head_bit i j loc distinct x s ks (endpoints s).1 (endpoints s).2]
    change (x (i (loc s)) != x (j (loc s))) = true at crossed
    have recover : ∀ a b r : Bool, (a != b) = true → ((if r then b else a) ^^ r) = a :=
      by decide
    exact recover _ _ _ crossed

end Levine.SignedCorePrice
