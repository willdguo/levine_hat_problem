import Levine.SevenProductRouteTable

/-! Every physical seven-hat self-pair enters one of the normalized
placements; only thirty of them can support two high exteriors. -/

namespace Levine.SevenProduct
open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

set_option maxRecDepth 65536
set_option maxHeartbeats 150000000

attribute [local irreducible] Signed.rows RouteTable.groups Cases.excluded survivors

private theorem select {n : ℕ} (A B : Fin 7 ↪ Fin n) (r : Overlap) (E : Exact r A B)
    (f : Signed.Row) (hs : Covers (constraints f.left f.triple f.offset f.reversal) r)
    (opts : List (Bool × Layout))
    (h : (overlapChoices (fastConstraints f.left f.triple f.offset f.reversal)).all
      (fun l => opts.any (fun p => situated f (assignment l) p.2))=true) :
    ∃ p∈opts,situated f r p.2=true := by
  rw [fastConstraints_eq] at h
  have hit := List.all_eq_true.mp h (List.ofFn r) (mem_overlapChoices A B r E _ hs)
  rw [assigned] at hit
  exact List.any_eq_true.mp hit

theorem route {n : ℕ} (A B : Fin 7 ↪ Fin n) (r : Overlap) (E : Exact r A B)
    (f : Signed.Row) (hf : f∈Signed.rows) (H : Covers (constraints f.left f.triple f.offset f.reversal) r) :
    ∃ v∈Cases.excluded.map Prod.fst ++ survivors, situated f r v=true := by
  obtain ⟨i,hi⟩ := List.get_of_mem hf
  have chk : RouteTable.routed i=true :=
    List.all_eq_true.mp RouteTable.checked i (List.mem_finRange i)
  subst f
  obtain ⟨p,hp,loc⟩ := select A B r E (Signed.rows.get i) H (RouteTable.group i) chk
  exact ⟨p.2,RouteTable.registered i p hp,loc⟩

private theorem shift_eq (a b : GraphRelabel.Change) (f h : Frame) :
    Signed.form (oldShift a b f h)=shift a b f h := by
  change Triangle.decode (encode (shift a b f h))=_
  rw [encode_eq,Triangle.decode_label]

private theorem rightFrame_eq (a b : GraphRelabel.Change) :
    Signed.rightFrame (Triangle.oldSlot b) (secondFrame a b).triple=secondFrame a b := by
  exact congrArg₂ Frame.mk (funext (tripleAt_frame (secondFrame a b))) rfl

private theorem to_physical {n : ℕ} {hn : 0<n} {g : Strategy n}
    {T : Three →ₗ[Bit] Observations n} {y z : Observations n}
    (A : Chart hn g T y) (B : Chart hn g T z) (r : Overlap) (E : Exact r A.hats B.hats)
    (row : Signed.Row) (hr : row∈Signed.rows)
    (left : row.left=Triangle.oldSlot A.change) (right : row.right=Triangle.oldSlot B.change)
    (tr : row.triple=(secondFrame A.change B.change).triple)
    (rev : row.reversal=(B.change.reverseAll != A.change.reverseAll))
    (offs : row.offset=oldShift A.change B.change (firstFrame A.change) (secondFrame A.change B.change))
    (v : Layout) (site : situated row r v=true) :
    v.Matches A B ∧ Aligned A.change B.change v.P v.Q := by
  simp only [situated,missing_length,fastSecond_eq,Bool.and_eq_true,beq_iff_eq,and_assoc] at site
  obtain ⟨p,q,rv,w,loc⟩ := site
  have size : v.width=width r := by simp [Layout.width,width,w]
  obtain ⟨e,ea,eb⟩ := exact_embedding A.hats B.hats r E
  let place := (finCongr size).toEmbedding.trans e
  have mapA (i : Fin 7) : finCongr size (v.a i)=firstHat r i := Fin.ext rfl
  have mapB (i : Fin 7) : finCongr size (v.b i)=secondHat r i :=
    Fin.ext (beq_iff_eq.mp (List.all_eq_true.mp loc i (List.mem_finRange i)))
  obtain ⟨hP,hQ⟩ := Signed.read_tables hr
  rw [left] at hP
  rw [right,tr,rightFrame_eq,offs,shift_eq] at hQ
  have pg : v.P=row.leftGauge := congrArg (fun t : ℕ => (⟨false,fun a => nibble t a.val⟩:Gauge)) p
  have qg : v.Q=row.rightGauge := congrArg₂ (fun t s => (⟨s,fun a => nibble t a.val⟩:Gauge)) q rv
  have aligned : Aligned A.change B.change v.P v.Q := by
    rw [pg,qg]
    exact aligned_of_reads A.change B.change _ _ hP hQ
  refine ⟨⟨place,fun i => ?_,fun i => ?_,rv.trans rev,aligned.cover⟩,aligned⟩
  · exact (congrArg e (mapA i)).trans (ea i)
  · exact (congrArg e (mapB i)).trans (eb i)

theorem normalized {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} (A : Chart hn g T y) (B : Chart hn g T z) :
    (∃ p∈Cases.excluded, p.1.Matches A B) ∨ ∃ v∈survivors,v.Matches A B ∧ Aligned A.change B.change v.P v.Q := by
  obtain ⟨r,E⟩ := actual_overlap A.hats B.hats
  let f := firstFrame A.change
  let h := secondFrame A.change B.change
  let s := oldShift A.change B.change f h
  let rev := B.change.reverseAll != A.change.reverseAll
  let k := Triangle.oldSlot A.change
  let l := Triangle.oldSlot B.change
  have geom := physical_oriented A B r E
  have H : Covers (constraints k h.triple s rev) r := constrained k h s rev r geom
  have key : shapeKey (tripleEdges h.triple)=Bases.key k := by
    rw [tripleEdges_frame,← Bases.key_correct,← equal_keys f h s rev r A.hats B.hats geom E]
    rfl
  obtain ⟨row,hr,rl,rr,tr,rv,os⟩ := Signed.belongs (k:=k) (l:=l) (t:=h.triple) (b:=rev) (s:=s)
    (Bases.belongs k h.triple (tripleValid_of_onto h (second_onto _ _)) key) (Signed.fits_actual _ _)
    (consistent_of_covers A.hats B.hats r E _ H)
  obtain ⟨v,hv,site⟩ := route A.hats B.hats r E row hr (by simpa only [rl,tr,os,rv] using H)
  have hp := to_physical A B r E row hr rl rr tr rv os v site
  rcases List.mem_append.mp hv with a|b
  · obtain ⟨p,ep,rfl⟩ := List.mem_map.mp a
    exact Or.inl ⟨p,ep,hp.1⟩
  · exact Or.inr ⟨v,b,hp⟩

/-- Every simultaneous pair of high seven-hat diagrams has one of the
thirty normalized placements, including every possible coincidence of their hats. -/
theorem high_survivor {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} (A : Chart hn g T y) (B : Chart hn g T z)
    (hT : Maximizes (halfRange hn g) T) (hy : 16/5<exterior (halfRange hn g) T y)
    (hz : 16/5<exterior (halfRange hn g) T z) :
    ∃ v∈survivors,v.Matches A B ∧ Aligned A.change B.change v.P v.Q := by
  rcases normalized A B with ⟨p,hp,fits⟩|h
  · rcases Cases.excludes A B hT hp fits with low|low
    · exact (hy.not_ge low).elim
    · exact (hz.not_ge low).elim
  · exact h

end Levine.SevenProduct
