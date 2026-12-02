import Levine.SevenProductFresh

/-! Local names for a list of product edges. A local naming includes
the seven distinguished hats and can be extended with every possible
ordered pair of physical endpoints. -/

namespace Levine.SevenProduct

open CutSpace FiniteGame

structure Term where
  slot : Square
  source : ℕ
  target : ℕ
  deriving DecidableEq

def Term.ofPair (u : Square) {m : ℕ} (p : Fin m × Fin m) : Term := ⟨u,p.1.val,p.2.val⟩

def coreNamed {m n : ℕ} (core : Fin 7 ↪ Fin n) (e : Fin m ↪ Fin n) : Prop :=
  ∀ i,∃ j, j.val=i.val ∧ e j=core i

def termNamed {m n : ℕ} (edges : Square → Fin n × Fin n) (e : Fin m ↪ Fin n) (t : Term) : Prop :=
  ∃ i j, i.val=t.source ∧ j.val=t.target ∧ sameArrow (e i,e j) (edges t.slot)

def Named {m n : ℕ} (core : Fin 7 ↪ Fin n) (edges : Square → Fin n × Fin n)
    (e : Fin m ↪ Fin n) (ts : List Term) : Prop :=
  coreNamed core e ∧ ∀ t∈ts,termNamed edges e t

theorem Named.empty {n : ℕ} (core : Fin 7 ↪ Fin n) (edges : Square → Fin n × Fin n) :
    Named core edges core [] := ⟨fun i => ⟨i,rfl,rfl⟩,by simp⟩

theorem Extension.include_val {m : ℕ} (t : Extension m) (i : Fin m) : (t.include i).val=i.val := by
  cases t <;> rfl

theorem Named.step {m n : ℕ} {core : Fin 7 ↪ Fin n} {edges : Square → Fin n × Fin n}
    {e : Fin m ↪ Fin n} {ts : List Term} (H : Named core edges e ts) (u : Square)
    (positive : 0<m) : ∃ t∈choices m positive,∃ e' : Fin t.count ↪ Fin n,
      Named core edges e' (ts++[Term.ofPair u t.pair]) := by
  obtain ⟨t,ht,e',ext,edge⟩ := extension_complete positive e (edges u).1 (edges u).2
  refine ⟨t,ht,e',?_,?_⟩
  · intro k
    obtain ⟨j,eq,hj⟩ := H.1 k
    exact ⟨t.include j,(t.include_val _).trans eq,(ext j).trans hj⟩
  · intro q hq
    rcases List.mem_append.mp hq with old|last
    · obtain ⟨i,j,hi,hj,arr⟩ := H.2 q old
      exact ⟨t.include i,t.include j,(t.include_val _).trans hi,(t.include_val _).trans hj,
        by simpa only [ext] using arr⟩
    · obtain rfl := List.mem_singleton.mp last
      exact ⟨t.pair.1,t.pair.2,rfl,rfl,edge⟩

def needed : List Term → ℕ
  | [] => 7
  | t::ts => max (max (t.source+1) (t.target+1)) (needed ts)

theorem needed_le {m : ℕ} (ts : List Term) (core : 7≤m)
    (h : ∀ t∈ts,t.source<m ∧ t.target<m) : needed ts≤m := by
  induction ts with
  | nil => exact core
  | cons t ts ih =>
    have i := h t (by simp)
    exact max_le (max_le i.1 i.2) (ih (fun q hq => h q (List.mem_cons_of_mem _ hq)))

theorem Named.needed_le {m n : ℕ} {core : Fin 7 ↪ Fin n} {edges : Square → Fin n × Fin n}
    {e : Fin m ↪ Fin n} {ts : List Term} (H : Named core edges e ts) : needed ts≤m := by
  apply Levine.SevenProduct.needed_le
  · obtain ⟨j,eq,_⟩ := H.1 6
    have z : j.val=6 := eq
    omega
  · intro t ht
    obtain ⟨i,j,hi,hj,_⟩ := H.2 t ht
    exact ⟨hi ▸ i.isLt,hj ▸ j.isLt⟩

def reducePair (s t : ℕ) : ℕ × ℕ :=
  if s=t then (0,0) else if s<7 then (s,if t<7 then t else 7) else if t<7 then (7,t) else (7,8)

def Term.single (t : Term) : Term := ⟨t.slot,(reducePair t.source t.target).1,(reducePair t.source t.target).2⟩

private theorem core_at {m n : ℕ} {core : Fin 7 ↪ Fin n} {e : Fin m ↪ Fin n}
    (H : coreNamed core e) (i : Fin m) (hi : i.val<7) : e i=core ⟨i.val,hi⟩ := by
  obtain ⟨j,eq,hj⟩ := H ⟨i.val,hi⟩
  exact congrArg e (Fin.ext eq.symm) |>.trans hj

private theorem core_outside {m n : ℕ} {core : Fin 7 ↪ Fin n} {e : Fin m ↪ Fin n}
    (H : coreNamed core e) (i : Fin m) (hi : ¬i.val<7) : e i ∉ Set.range core := by
  rintro ⟨k,eq⟩
  obtain ⟨j,hj,he⟩ := H k
  have same := e.injective (he.trans eq)
  exact hi (same ▸ hj ▸ k.isLt)

private theorem sameArrow_trans {I : Type*} {p q r : I×I} (hp : sameArrow p q) (hq : sameArrow q r) :
    sameArrow p r := by
  rcases hp with rfl | ⟨l,ql⟩
  · exact hq
  rcases hq with rfl|⟨_,s⟩
  · exact Or.inr ⟨l,ql⟩
  · exact Or.inr ⟨l,s⟩

theorem single_named {m n : ℕ} {core : Fin 7 ↪ Fin n} {edges : Square → Fin n × Fin n}
    {e : Fin m ↪ Fin n} {t : Term} (HC : coreNamed core e) (H : termNamed edges e t) :
    ∃ w, ∃ z : Fin w ↪ Fin n, Named core edges z [t.single] := by
  obtain ⟨i,j,hi,hj,eq⟩ := H
  let u := t.slot
  have cons {w : ℕ} (z : Fin w ↪ Fin n) (C : coreNamed core z) (ii jj : Fin w)
      (src : ii.val=(reducePair i.val j.val).1) (dst : jj.val=(reducePair i.val j.val).2)
      (arr : sameArrow (z ii,z jj) (e i,e j)) : ∃ w, ∃ z : Fin w ↪ Fin n, Named core edges z [t.single] := by
    refine ⟨w,z,C,?_⟩
    intro v hv
    obtain rfl := List.mem_singleton.mp hv
    exact ⟨ii,jj,by simpa only [Term.single,hi,hj] using src,by simpa only [Term.single,hi,hj] using dst,
      sameArrow_trans arr eq⟩
  by_cases loop : i=j
  · subst j
    exact cons core (fun k => ⟨k,rfl,rfl⟩) 0 0 (by simp [reducePair]) (by simp [reducePair]) (Or.inr ⟨rfl,rfl⟩)
  have diff : i.val≠j.val := fun z => loop (Fin.ext z)
  by_cases ii : i.val<7
  · by_cases jj : j.val<7
    · exact cons core (fun k => ⟨k,rfl,rfl⟩) ⟨i.val,ii⟩ ⟨j.val,jj⟩
        (by simp [reducePair,diff,ii,jj]) (by simp [reducePair,diff,ii,jj])
        (Or.inl (Prod.ext (core_at HC i ii).symm (core_at HC j jj).symm))
    · let z := Fin.Embedding.snoc core (core_outside HC j jj)
      refine cons z (fun k => ⟨k.castSucc,rfl,Fin.Embedding.snoc_castSucc⟩)
        (Fin.castSucc ⟨i.val,ii⟩) (Fin.last 7) (by simp [reducePair,diff,ii,jj])
        (by simp [reducePair,diff,ii,jj]) (Or.inl ?_)
      exact Prod.ext (Fin.Embedding.snoc_castSucc.trans (core_at HC i ii).symm) Fin.Embedding.snoc_last
  · let z := Fin.Embedding.snoc core (core_outside HC i ii)
    by_cases jj : j.val<7
    · refine cons z (fun k => ⟨k.castSucc,rfl,Fin.Embedding.snoc_castSucc⟩)
        (Fin.last 7) (Fin.castSucc ⟨j.val,jj⟩) (by simp [reducePair,diff,ii,jj])
        (by simp [reducePair,diff,ii,jj]) (Or.inl ?_)
      exact Prod.ext Fin.Embedding.snoc_last (Fin.Embedding.snoc_castSucc.trans (core_at HC j jj).symm)
    · have outside : e j ∉ Set.range z := by
        rintro ⟨k,hk⟩
        revert hk
        refine Fin.lastCases ?_ (fun a => ?_) k
        · intro hk
          exact loop (e.injective (Fin.Embedding.snoc_last.symm.trans hk))
        · intro ha
          exact core_outside HC j jj ⟨a,Fin.Embedding.snoc_castSucc.symm.trans ha⟩
      let z' := Fin.Embedding.snoc z outside
      refine cons z' (fun k => ⟨k.castSucc.castSucc,rfl,Fin.Embedding.snoc_castSucc.trans Fin.Embedding.snoc_castSucc⟩)
        (Fin.last 7).castSucc (Fin.last 8) (by simp [reducePair,diff,ii,jj])
        (by simp [reducePair,diff,ii,jj]) (Or.inl ?_)
      exact Prod.ext (Fin.Embedding.snoc_castSucc.trans Fin.Embedding.snoc_last) Fin.Embedding.snoc_last

end Levine.SevenProduct
