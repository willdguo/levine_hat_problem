import Levine.BookPairs
import Levine.SevenProductFresh

/-! The book product test explores eight ordered pairs. A new physical
hat receives the next unused name. A tested prefix may terminate the
search whenever its price bounds every completion. -/

namespace Levine.Books.EdgeSearch

open SevenProduct

def nonloops (m : ℕ) (pos : 0<m) : List (Extension m) :=
  (choices m pos).filter fun f => decide (f.pair.1≠f.pair.2)

/-- Every ordered pair with different endpoints is represented. Two
previously unused hats get consecutive names in either physical order. -/
theorem next_pair {m n : ℕ} (pos : 0<m) (e : Fin m ↪ Fin n) (a b : Fin n) (diff : a≠b) :
    ∃ f∈nonloops m pos, ∃ e' : Fin f.count ↪ Fin n, (∀ i,e' (f.include i)=e i) ∧
        e' f.pair.1=a ∧ e' f.pair.2=b := by
  obtain ⟨f,hf,e',keep,same⟩ := extension_complete pos e a b
  rcases same with eq|bad
  · have first := congrArg Prod.fst eq
    have last := congrArg Prod.snd eq
    have distinct : f.pair.1≠f.pair.2 := fun h => diff (first.symm.trans ((congrArg e' h).trans last))
    exact ⟨f,List.mem_filter.mpr ⟨hf,decide_eq_true distinct⟩,e',keep,first,last⟩
  · exact (diff bad.2).elim

private theorem include_val {m} (f : Extension m) (i : Fin m) : (f.include i).val=i.val := by
  cases f <;> rfl

structure PrefixEdge where
  slot : Square
  head : ℕ
  tail : ℕ
  deriving DecidableEq

def record {m} (u : Square) (f : Extension m) : PrefixEdge :=
  ⟨u,f.pair.1.val,f.pair.2.val⟩

def Located {k m n : ℕ} (core : Fin k ↪ Fin n) (e : Fin m ↪ Fin n)
    (edges : Square → Fin n×Fin n) (pre : List PrefixEdge) : Prop :=
  (∀ i : Fin k, ∃ j : Fin m,j.val=i.val ∧ e j=core i) ∧
  ∀ t∈pre, ∃ i j : Fin m, i.val=t.head ∧ j.val=t.tail ∧ e i=(edges t.slot).1 ∧ e j=(edges t.slot).2

private theorem initial {k n : ℕ} (core : Fin k ↪ Fin n) (edges : Square → Fin n×Fin n) :
    Located core core edges [] := ⟨fun i => ⟨i,rfl,rfl⟩,by simp⟩

private theorem advance {k m n : ℕ} {core : Fin k ↪ Fin n} {e : Fin m ↪ Fin n}
    {edges : Square → Fin n×Fin n} {pre : List PrefixEdge} (loc : Located core e edges pre)
    (pos : 0<m) (u : Square) (diff : (edges u).1≠(edges u).2) :
    ∃ f∈nonloops m pos, ∃ e' : Fin f.count ↪ Fin n,
      Located core e' edges (pre++[record u f]) := by
  obtain ⟨f,hf,e',keep,first,last⟩ := next_pair pos e _ _ diff
  refine ⟨f,hf,e',?_,?_⟩
  · intro i
    obtain ⟨j,hj,eq⟩ := loc.1 i
    exact ⟨f.include j,(include_val f j).trans hj,(keep j).trans eq⟩
  · intro t h
    rcases List.mem_append.mp h with before|now
    · obtain ⟨i,j,hi,hj,ei,ej⟩ := loc.2 _ before
      exact ⟨f.include i,f.include j,(include_val f i).trans hi,(include_val f j).trans hj,
        (keep i).trans ei,(keep j).trans ej⟩
    · obtain rfl := List.mem_singleton.mp now
      exact ⟨f.pair.1,f.pair.2,rfl,rfl,first,last⟩

abbrev PriceTest := ℕ → List PrefixEdge → List Square → Bool

def check (price : PriceTest) : List Square → ℕ → List PrefixEdge → Bool
  | [],m,pre => price m pre []
  | u::rest,m,pre =>
    price m pre (u::rest) || if h : 0<m then
      (nonloops m h).all (fun f => check price rest f.count (pre++[record u f])) else false

/-- A successful test can stand for any exact production of the
required physical price. It must cover every unassigned endpoint,
including hats that have not occurred in either original chart. -/
theorem complete {k n : ℕ} (core : Fin k ↪ Fin n) (edges : Square → Fin n×Fin n)
    (different : ∀ u,(edges u).1≠(edges u).2) (price : PriceTest) (P : Prop)
    (valid : ∀ m (e : Fin m ↪ Fin n) pre todo, Located core e edges pre →
      price m pre todo=true → P)
    {m : ℕ} (todo : List Square) (e : Fin m ↪ Fin n) (pre : List PrefixEdge)
    (loc : Located core e edges pre) (accepted : check price todo m pre=true) : P := by
  induction todo generalizing m pre with
  | nil => exact valid m e pre [] loc accepted
  | cons u todo ih =>
    unfold check at accepted
    rw [Bool.or_eq_true] at accepted
    rcases accepted with stop|next
    · exact valid m e pre _ loc stop
    · by_cases pos : 0<m
      · rw [dif_pos pos] at next
        obtain ⟨f,hf,e',actual⟩ := advance loc pos u (different u)
        exact ih e' _ actual (List.all_eq_true.mp next f hf)
      · simp [pos] at next

theorem all_eight {k n : ℕ} (core : Fin k ↪ Fin n) (edges : Square → Fin n×Fin n)
    (different : ∀ u,(edges u).1≠(edges u).2) (price : PriceTest) (P : Prop)
    (valid : ∀ m (e : Fin m ↪ Fin n) pre todo, Located core e edges pre → price m pre todo=true → P)
    (accepted : check price (List.finRange 8) k []=true) : P :=
  complete core edges different price P valid _ core [] (initial _ _) accepted

end Levine.Books.EdgeSearch
