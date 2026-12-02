import Levine.MixedFastLayout
import Levine.MixedSearch
import Levine.MixedSamples

/-! Checking a mixed placement one old basis at a time. A failed
candidate has a zero direction or a pair of old edges with incompatible
intersection counts. A surviving basis is checked with its own list of
priced completions. -/

namespace Levine.Mixed.BasisFilter

open Terminal OldProfile
open SevenProduct (Triple Square preferred oldCode tripleValid meet swapEnds)

abbrev Name := Slot × Triple

private def leftEdges (k : Slot) := tripleEdges 0 (preferred k).triple

private theorem left_edges (k : Slot) :
    leftEdges k = fun i => (coreScreen 0).edge ((preferred k).slot i) := tripleEdges_frame 0 _

def marker (c : Fin 10) (k : Slot) (rows : List Name) (t : Triple) (tag : ℕ) : Bool :=
  if tag<7 then oldCode t (Fin.ofNat 7 tag)==0 else
  if tag<56 then
    let i := Fin.ofNat 7 (tag-7)
    let j := Fin.ofNat 7 ((tag-7)/7)
    meet (tripleEdges c t i) (tripleEdges c t j) != meet (leftEdges k i) (leftEdges k j)
  else rows.any (fun p => p.2==t)

def block (test : Triple → Bool) (a : Fin 64) : Bool :=
  (List.finRange 64).all fun i => test (Fin.ofNat 4096 (64*a.val+i.val))

theorem tested {test : Triple → Bool} (checks : ∀ a,block test a=true) (t : Triple) : test t=true := by
  let a : Fin 64 := ⟨t.val/64,by omega⟩
  let j : Fin 64 := ⟨t.val%64,Nat.mod_lt _ (by decide)⟩
  have h := List.all_eq_true.mp (checks a) j (List.mem_finRange _)
  have eq : Fin.ofNat 4096 (64*a.val+j.val)=t := by
    apply Fin.ext
    change (64*(t.val/64)+t.val%64)%4096=t.val
    omega
  simpa only [eq] using h

def normals (rows : List Name) : Bool :=
  rows.all fun e => (List.finRange 15).all fun l => !fits e.2 l || l==e.1

def At (c : Fin 10) (k l : Slot) (t : Triple) : Prop :=
  ∀ s rev, Consistent (constraints c k t s rev)=true → ∀ w∈completions (constraints c k t s rev),
    (normalized c (preferred k) (frame t l) s rev (assignment (coreScreen c).size w)).failsJoint

def AtLeft (c : Fin 10) (k : Slot) : Prop :=
  ∀ l, (c,k,l)∈CoreGeometry.possible → ∀ t, tripleValid t=true → fits t l=true →
    sameShape c k t → At c k l t

theorem covers {c : Fin 10} {k : Slot} (entries : List Name) (tag : Triple → ℕ)
    (h : ∀ t, marker c k entries t (tag t)=true) (ns : normals entries=true)
    (prices : ∀ p∈entries, At c k p.1 p.2) : AtLeft c k := by
  intro l _ t valid good shape
  specialize h t
  unfold marker at h
  split at h
  · have nz := List.all_eq_true.mp valid (Fin.ofNat 7 (tag t)) (List.mem_finRange _)
    exact ((bne_iff_ne.mp nz) (beq_iff_eq.mp h)).elim
  · split at h
    · simp only [left_edges] at h
      exact ((bne_iff_ne.mp h) (shape _ _)).elim
    · obtain ⟨⟨b,u⟩,mem,eq⟩ := List.any_eq_true.mp h
      obtain rfl : u=t := beq_iff_eq.mp eq
      have found := List.all_eq_true.mp (List.all_eq_true.mp ns (b,u) mem) l (List.mem_finRange _)
      have same : l=b := by simpa only [good,Bool.not_true,Bool.false_or,beq_iff_eq] using found
      subst l
      exact prices (b,u) mem

private def oldPairs (c : Fin 10) (k : Slot) (t : Triple) (s : Square) (rev : Bool) :=
  (List.finRange 7).flatMap fun i =>
    let a := swapEnds (rev != SevenHat.oddDot s.val (i.val+1)) (leftEdges k i)
    let b := tripleEdges c t i
    [(b.1,a.1),(b.2,a.2)]

private theorem old_pairs (c : Fin 10) (k : Slot) (t : Triple) (s : Square) (rev : Bool) :
    oldPairs c k t s rev=constraints c k t s rev := by simp only [oldPairs,constraints,left_edges]

def routes (c : Fin 10) (k l : Slot) (t : Triple) (list : List Layout) : Bool :=
  ([false,true] : List Bool).all fun rev => (List.finRange 8).all fun s =>
    let p := oldPairs c k t s rev
    !Consistent p || (completions p).all fun w =>
      list.contains (fastNormalized c (preferred k) (frame t l) s rev (assignment (coreScreen c).size w))

theorem routed {c : Fin 10} {k l : Slot} {t : Triple} (list : List Layout)
    (checks : routes c k l t list=true) (prices : ∀ v∈list,v.failsJoint) : At c k l t := by
  intro s rev consistent w member
  have m := List.all_eq_true.mp (List.all_eq_true.mp checks rev (by cases rev <;> simp)) s (List.mem_finRange _)
  simp only [old_pairs,consistent,Bool.not_true,Bool.false_or,fast_normalized] at m
  exact prices _ (List.contains_iff_mem.mp (List.all_eq_true.mp m w member))

def slice (c : Fin 10) (data : List Entry) (start len : ℕ) : List Layout :=
  ((data.drop start).take len).map (fun p => p.1.on c)

theorem priced_slice {c : Fin 10} {data : List Entry}
    (prices : ∀ p∈data,(p.1.on c).failsJoint) (start len : ℕ) :
    ∀ p∈slice c data start len,p.failsJoint := by
  intro p h
  obtain ⟨e,he,rfl⟩ := List.mem_map.mp h
  exact prices e (List.mem_of_mem_drop (List.mem_of_mem_take he))

abbrev Group := Name × List Layout

def groupCheck (c : Fin 10) (k : Slot) (g : Group) := routes c k g.1.1 g.1.2 g.2

theorem checked_groups {c : Fin 10} {k : Slot} (groups : List Group) (tag : Triple → ℕ)
    (marks : ∀ t,marker c k (groups.map Prod.fst) t (tag t)=true)
    (normal : normals (groups.map Prod.fst)=true) (checked : groups.all (groupCheck c k)=true)
    (prices : ∀ v∈groups.flatMap Prod.snd,v.failsJoint) : AtLeft c k := by
  apply covers (groups.map Prod.fst) tag marks normal
  intro p h
  obtain ⟨g,mem,rfl⟩ := List.mem_map.mp h
  exact routed _ (List.all_eq_true.mp checked g mem)
    (fun v hv => prices v (List.mem_flatMap.mpr ⟨g,mem,hv⟩))

end Levine.Mixed.BasisFilter
