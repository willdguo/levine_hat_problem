import Levine.BookEdgeSearch

/-! Renaming a single test arrow preserves every book hat. When both
endpoints are new, their order gives them the two consecutive names. -/

namespace Levine.BookPair.PriceSearch

open SevenProduct Books.EdgeSearch
open private advance from Levine.BookEdgeSearch

def singleName (k : ℕ) (t : PrefixEdge) : PrefixEdge :=
  ⟨t.slot,if t.head<k then t.head else k,
    if t.tail<k then t.tail else if t.head<k then k else k+1⟩

theorem record_name {k : ℕ} (u : Square) (f : Extension k) :
    singleName k (record u f)=record u f := by
  cases f with
  | inside a b => simp [singleName,record,Extension.pair,a.isLt,b.isLt]
  | oldNew a => simp [singleName,record,Extension.pair,a.isLt]
  | newOld b => simp [singleName,record,Extension.pair,b.isLt]
  | twoNew => simp [singleName,record,Extension.pair]

theorem start {k n : ℕ} (c : Fin k ↪ Fin n) (ed : Square → Fin n × Fin n) :
    Located c c ed [] := ⟨fun i => ⟨i,rfl,rfl⟩,by simp⟩

theorem place_next {k m n : ℕ} {c : Fin k ↪ Fin n} {e : Fin m ↪ Fin n}
    {ed : Square → Fin n × Fin n} {pre : List PrefixEdge} (loc : Located c e ed pre)
    (positive : 0<m) (u : Square) (h : (ed u).1≠(ed u).2) :
    ∃ f∈nonloops m positive,∃ e' : Fin f.count ↪ Fin n,
      Located c e' ed (pre++[record u f]) := advance loc positive u h

private theorem positions {k m n : ℕ} (c : Fin k ↪ Fin n) (e : Fin m ↪ Fin n)
    (hc : ∀ i : Fin k,∃ j : Fin m,j.val=i.val ∧ e j=c i) (i : Fin m) (j : Fin k) :
    i.val=j.val ↔ e i=c j := by
  obtain ⟨t,ht,he⟩ := hc j
  exact ⟨fun eq => (congrArg e (Fin.ext (eq.trans ht.symm))).trans he,
    fun eq => (congrArg Fin.val (e.injective (eq.trans he.symm))).trans ht⟩

private theorem agree_coordinate {k m l n : ℕ} (c : Fin k ↪ Fin n)
    (e : Fin m ↪ Fin n) (f : Fin l ↪ Fin n)
    (hc : ∀ i : Fin k,∃ j : Fin m,j.val=i.val ∧ e j=c i)
    (hf : ∀ i : Fin k,∃ j : Fin l,j.val=i.val ∧ f j=c i)
    (i : Fin m) (j : Fin l) (eq : e i=f j) :
    (i.val<k ↔ j.val<k) ∧ (i.val<k → i.val=j.val) := by
  have first (h : i.val<k) : j.val=i.val :=
    (positions c f hf j ⟨i.val,h⟩).mpr (eq.symm.trans ((positions c e hc i ⟨i.val,h⟩).mp rfl))
  have second (h : j.val<k) : i.val=j.val :=
    (positions c e hc i ⟨j.val,h⟩).mpr (eq.trans ((positions c f hf j ⟨j.val,h⟩).mp rfl))
  exact ⟨⟨fun h => (first h).symm ▸ h,fun h => (second h).symm ▸ h⟩,fun h => (first h).symm⟩

/-- The names assigned to a single arrow depend only on its physical
endpoints and the book hats, even if earlier arrows introduced other hats. -/
theorem single_located {k m n : ℕ} {c : Fin k ↪ Fin n} {e : Fin m ↪ Fin n}
    {ed : Square → Fin n × Fin n} {pre : List PrefixEdge} (positive : 0<k)
    (loc : Located c e ed pre) {t : PrefixEdge} (ht : t∈pre) (diff : (ed t.slot).1≠(ed t.slot).2) :
    ∃ sz,∃ f : Fin sz ↪ Fin n,Located c f ed [singleName k t] := by
  obtain ⟨i,j,hi,hj,src,dst⟩ := loc.2 t ht
  obtain ⟨v,_,f,found⟩ := place_next (start c ed) positive t.slot diff
  let w := record t.slot v
  change Located c f ed [w] at found
  obtain ⟨a,b,ha,hb,sa,sb⟩ := found.2 w (by simp)
  have aa := agree_coordinate c e f loc.1 found.1 i a (src.trans sa.symm)
  have bb := agree_coordinate c e f loc.1 found.1 j b (dst.trans sb.symm)
  rw [hi,ha] at aa
  rw [hj,hb] at bb
  have eq : singleName k t=singleName k w := by
    dsimp only [singleName]
    simp only [←aa.1,←bb.1]
    by_cases x : t.head<k <;> by_cases y : t.tail<k <;>
      simp only [x,y,if_true,if_false] <;> congr 1 <;>
      first | exact aa.2 x | exact bb.2 y
  rw [record_name] at eq
  exact ⟨_,f,eq.symm ▸ found⟩

end Levine.BookPair.PriceSearch
