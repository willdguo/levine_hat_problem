import Levine.SevenProductTerms

/-! Every group of product edges can be integrated on precisely the named
hats it uses. Hats introduced for earlier groups can be discarded here. -/

namespace Levine.SevenProduct
open CutSpace FiniteGame

theorem needed_seven (ts : List Term) : 7≤needed ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih => exact le_trans ih (le_max_right _ _)

theorem needed_source {ts : List Term} {t : Term} (h : t∈ts) :
    t.source<needed ts ∧ t.target<needed ts := by
  induction ts with
  | nil => simp at h
  | cons a ts ih =>
    rcases List.mem_cons.mp h with rfl|mem
    · change t.source+1≤max (max (t.source+1) (t.target+1)) (needed ts) ∧
        t.target+1≤max (max (t.source+1) (t.target+1)) (needed ts)
      exact ⟨le_trans (le_max_left _ _) (le_max_left _ _),le_trans (le_max_right _ _) (le_max_left _ _)⟩
    · exact ⟨(ih mem).1.trans_le (le_max_right _ _),(ih mem).2.trans_le (le_max_right _ _)⟩

def takeNamed {m n w : ℕ} (e : Fin m ↪ Fin n) (h : w≤m) : Fin w ↪ Fin n :=
  ⟨fun i => e (Fin.castLE h i),fun _ _ eq => Fin.ext (congrArg (fun z : Fin m => z.val) (e.injective eq))⟩

theorem Named.trim {m n : ℕ} {core : Fin 7 ↪ Fin n} {edges : Square → Fin n × Fin n}
    {e : Fin m ↪ Fin n} {ts : List Term} (H : Named core edges e ts) :
    Named core edges (takeNamed e H.needed_le) ts := by
  constructor
  · intro i
    obtain ⟨j,eq,he⟩ := H.1 i
    let p : Fin (needed ts) := ⟨i.val,i.isLt.trans_le (needed_seven _)⟩
    exact ⟨p,rfl,(congrArg e (Fin.ext eq.symm)).trans he⟩
  · intro t ht
    obtain ⟨i,j,hi,hj,arr⟩ := H.2 t ht
    let p : Fin (needed ts) := ⟨t.source,(needed_source ht).1⟩
    let q : Fin (needed ts) := ⟨t.target,(needed_source ht).2⟩
    refine ⟨p,q,rfl,rfl,?_⟩
    change sameArrow (e (Fin.castLE _ p),e (Fin.castLE _ q)) _
    rw [show Fin.castLE H.needed_le p = i from Fin.ext hi.symm,
      show Fin.castLE H.needed_le q = j from Fin.ext hj.symm]
    exact arr

end Levine.SevenProduct
