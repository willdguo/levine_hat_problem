import Levine.CensusStars
import Levine.GraphRankOneUnsigned
import Levine.Terminal.Signature

/-! Orient an enumerated physical star list using the ten bits of the
published record format. The other five directions can always be fixed
by adding a formal character and optionally reversing all arrows. -/

namespace Levine.CensusOrientation

open Anchor CutSpace FiniteGame QuotientBridge QuotientSymmetry Terminal

private def indices (stars : List ℕ) (s : Slot) :=
  (stars.zipIdx.filter (fun z => z.1.testBit s.val)).map Prod.snd

private def placed {I : Type*} (hats : List I) (fallback : I) (k : ℕ) : I := hats[k]?.getD fallback

private theorem placed_get {I : Type*} (hats : List I) (fallback : I) {k : ℕ} (h : k<hats.length) :
    placed hats fallback k=hats[k] := by simp [placed,List.getElem?_eq_getElem h]

private theorem placed_inj {I : Type*} {hats : List I} (nd : hats.Nodup) (fallback : I) :
    Set.InjOn (placed hats fallback) {k | k<hats.length} := by
  intro a ha b hb eq
  rw [placed_get hats fallback ha,placed_get hats fallback hb] at eq
  exact congrArg Fin.val ((nd.get_inj_iff (i:=⟨a,ha⟩) (j:=⟨b,hb⟩)).mp eq)

private theorem placed_indices {I : Type*} (hats : List I) (tag : I → ℕ) (fallback : I) (s : Slot) :
    (indices (hats.map tag) s).map (placed hats fallback) =
      hats.filter (fun k => (tag k).testBit s.val) := by
  let f (z : I × ℕ) := (tag z.1).testBit s.val
  have h : ((hats.zipIdx.filter f).map (fun z => placed hats fallback z.2)) =
      (hats.zipIdx.filter f).map Prod.fst := by
    apply List.map_congr_left
    rintro ⟨k,i⟩ hm
    obtain ⟨hi,e⟩ := List.mem_zipIdx' (List.mem_filter.mp hm).1
    exact (placed_get hats fallback hi).trans e.symm
  change _ = hats.filter (fun k => (tag k).testBit s.val)
  conv_rhs => rw [←List.zipIdx_map_fst 0 hats]
  simp only [indices,List.zipIdx_map,List.filter_map,List.map_map]
  exact h

private theorem perm_two {I : Type*} {xs : List I} {a b : I} (h : xs.Perm [a,b]) :
    xs=[a,b] ∨ xs=[b,a] := by
  obtain ⟨x,y,rfl⟩ := List.length_eq_two.mp h.length_eq
  have hx := h.mem_iff.mp (show x∈[x,y] from by simp)
  rcases (show x=a ∨ x=b by simpa using hx) with hx|hx
  · subst a
    exact Or.inl (congrArg (List.cons x) h.cons_inv.eq_singleton)
  · subst b
    have swapped : [x,y].Perm [x,a] := h.trans (List.Perm.swap ..)
    exact Or.inr (congrArg (List.cons x) swapped.cons_inv.eq_singleton)

private theorem two_ends {n : ℕ} (i j : Point → Fin n) (dist : ∀ v, i v≠j v)
    (hats : List (Fin n)) (nd : hats.Nodup) (tag : Fin n → ℕ)
    (eq : ∀ k (s : Slot), (tag k).testBit s.val =
      (decide (k=i (numbered s)) != decide (k=j (numbered s))))
    (all : ∀ v, i v∈hats ∧ j v∈hats) (s : Slot) :
    let xs := (indices (hats.map tag) s).map (placed hats (i (numbered 0)))
    xs=[i (numbered s),j (numbered s)] ∨ xs=[j (numbered s),i (numbered s)] := by
  dsimp only
  rw [placed_indices]
  apply perm_two
  apply (List.perm_ext_iff_of_nodup (nd.filter _) (by simp [dist])).mpr
  intro a
  simp only [List.mem_filter,List.mem_cons,eq]
  by_cases h₁ : a=i (numbered s) <;> by_cases h₂ : a=j (numbered s)
  · exact (dist _ (h₁.symm.trans h₂)).elim
  · simp [h₁,(all _).1,dist]
  · simp [h₂,(all _).2,Ne.symm (dist _)]
  · simp [h₁,h₂]

private def pivot : Fin 5 → Slot := ![6,10,12,13,14]
private def free : Fin 10 → Slot := ![11,9,8,7,5,4,3,2,1,0]
private def key : Slot → Option (Fin 10) :=
  ![some 9,some 8,some 7,some 6,some 5,some 4,none,some 3,some 2,some 1,none,some 0,none,none,none]
private def reversed (w : ℕ) (s : Slot) :=
  ([11,9,8,7,5,4,3,2,1,0] : List ℕ).zipIdx.any (fun z => z.1==s.val && w.testBit z.2)

private theorem decode (w : ℕ) (stars : List ℕ) (s : Slot) :
    GraphRecord.ends w stars (s.val+1) =
      if reversed w s then (indices stars s).reverse else indices stars s := rfl

private theorem key_read : ∀ (w : Fin 1024) (s : Slot), reversed w.val s =
    match key s with | none => false | some i => w.val.testBit i.val := by decide +kernel

private theorem normalize (o : Slot → Bool) :
    ∃ (w : Fin 1024) (t : Four) (d : Bool), ∀ s, reversed w.val s=(o s != (member t (numbered s) != d)) := by
  obtain ⟨t,d,ht⟩ := (by decide : ∀ p : Fin 5 → Bool, ∃ (t : Four) (d : Bool), ∀ k,
    (member t (numbered (pivot k)) != d)=p k) (o ∘ pivot)
  let z (s : Slot) := o s != (member t (numbered s) != d)
  let w := GraphPrice.visible 10 (z ∘ free)
  refine ⟨w,t,d,fun s => ?_⟩
  change reversed w.val s=z s
  rw [key_read w s]
  cases h : key s with
  | none =>
    obtain ⟨a,rfl⟩ := (by decide : ∀ s : Slot, key s=none → ∃ a, pivot a=s) s h
    simp [z,ht]
  | some a =>
    obtain rfl := (by decide : ∀ s a, key s=some a → free a=s) s a h
    exact GraphPrice.binary_bit (z ∘ free) a

/-- Every ordered physical star list in this formal chart lifts to one
of exactly 1,024 possible orientation words in the catalogue encoding. -/
theorem signed_record {n : ℕ} (i j : Point → Fin n) (E : Four ≃ₗ[Bit] Four)
    (dist : ∀ v, i v≠j v) (hats : List (Fin n)) (nd : hats.Nodup) (tag : Fin n → ℕ)
    (bits : ∀ k (s : Slot), (tag k).testBit s.val =
      (decide (k=i (points E (numbered s))) != decide (k=j (points E (numbered s)))))
    (all : ∀ v, i (points E v)∈hats ∧ j (points E v)∈hats) :
    ∃ (w : Fin 1024) (c : GraphRelabel.Change), c.basis=E ∧
      (⟨w.val,hats.map tag⟩ : Signature).Realizes (c.head i j) (c.head j i) := by
  let I := i ∘ points E
  let J := j ∘ points E
  let place := placed hats (I (numbered 0))
  let us (s : Slot) := (indices (hats.map tag) s).map place
  let o (s : Slot) := decide (us s=[J (numbered s),I (numbered s)])
  have orig (s : Slot) : us s =
      if o s then [J (numbered s),I (numbered s)] else [I (numbered s),J (numbered s)] := by
    rcases two_ends I J (fun v => dist (points E v)) hats nd tag bits all s with h|h
    · change us s=[I (numbered s),J (numbered s)] at h
      exact (by simp [o,h,I,J,Function.comp_apply,dist])
    · change us s=[J (numbered s),I (numbered s)] at h
      simp [o,h]
  obtain ⟨w,t,d,hw⟩ := normalize o
  let c : GraphRelabel.Change := ⟨E,t,d⟩
  refine ⟨w,c,rfl,place,?_,fun s => ?_⟩
  · simpa only [List.length_map] using placed_inj nd (I (numbered 0))
  · change (GraphRecord.ends w.val (hats.map tag) (s.val+1)).map place = _
    have map : (GraphRecord.ends w.val (hats.map tag) (s.val+1)).map place =
        if reversed w.val s then (us s).reverse else us s := by
      rw [decode]
      split <;> simp [us,List.map_reverse]
    rw [map,orig,hw]
    change _ = [if member t (numbered s) != d then J (numbered s) else I (numbered s),
      if member t (numbered s) != d then I (numbered s) else J (numbered s)]
    cases o s <;> cases member t (numbered s) != d <;> rfl

end Levine.CensusOrientation
