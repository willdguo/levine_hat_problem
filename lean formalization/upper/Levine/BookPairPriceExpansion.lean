import Levine.BookPairEdgeNames

/-! A core endpoint has a single possible current name. A fresh
endpoint ranges over the extra hats already named and the two names
that can be introduced by the next arrow. -/

namespace Levine.BookPair.PriceSearch

open SevenProduct Books.EdgeSearch
open private known from Levine.SevenProductFresh

def endpoints (k m t : ℕ) : List ℕ :=
  if t<k then [t] else List.range' k (m+2-k)

def readExtension (m a b : ℕ) : Option (Extension m) :=
  if ha : a<m then
    if hb : b<m then if a=b then none else some (.inside ⟨a,ha⟩ ⟨b,hb⟩)
    else if b=m then some (.oldNew ⟨a,ha⟩) else none
  else if a=m then
    if hb : b<m then some (.newOld ⟨b,hb⟩) else if b=m+1 then some .twoNew else none
  else none

def expansions (k m : ℕ) (t : PrefixEdge) : List (Extension m) :=
  (endpoints k m t.head).flatMap fun a =>
    (endpoints k m t.tail).filterMap (readExtension m a)

private theorem endpoint_mem {k m x v : ℕ} (bound : x<m+2) (old : x<k → v=x)
    (fresh : k≤x → k≤v) : x∈endpoints k m v := by
  by_cases h : x<k
  · simp [endpoints,old h,h]
  · have hf := fresh (Nat.le_of_not_gt h)
    simp only [endpoints,if_neg (Nat.not_lt_of_ge hf),List.mem_range'_1]
    omega

private theorem parse_pair {m : ℕ} (f : Extension m) (diff : f.pair.1≠f.pair.2) :
    readExtension m f.pair.1.val f.pair.2.val=some f := by
  cases f with
  | inside a b =>
    have ne : a.val≠b.val := fun h => diff (Fin.ext h)
    simp [readExtension,Extension.pair,a.isLt,b.isLt,ne]
  | oldNew a => simp [readExtension,Extension.pair,a.isLt]
  | newOld b => simp [readExtension,Extension.pair,b.isLt]
  | twoNew => simp [readExtension,Extension.pair]

theorem mem_expansions (k : ℕ) {m : ℕ} (u : Square) (f : Extension m) (diff : f.pair.1≠f.pair.2) :
    f∈expansions k m (singleName k (record u f)) := by
  have width : f.count≤m+2 := by cases f <;> simp [Extension.count]
  let s := singleName k (record u f)
  have head : f.pair.1.val∈endpoints k m s.head := by
    apply endpoint_mem (f.pair.1.isLt.trans_le width)
    · intro h
      simp [s,singleName,record,h]
    · intro h
      simp [s,singleName,record,Nat.not_lt_of_ge h]
  have tail : f.pair.2.val∈endpoints k m s.tail := by
    apply endpoint_mem (f.pair.2.isLt.trans_le width)
    · intro h
      simp [s,singleName,record,h]
    · intro h
      simp only [s,singleName,record,if_neg (Nat.not_lt_of_ge h)]
      split <;> omega
  exact List.mem_flatMap.mpr ⟨f.pair.1.val,head,
    List.mem_filterMap.mpr ⟨f.pair.2.val,tail,parse_pair f diff⟩⟩

private theorem among {k : ℕ} (pos : 0<k) (f : Extension k) (d : f.pair.1≠f.pair.2) :
    f∈nonloops k pos := by
  apply List.mem_filter.mpr
  refine ⟨?_,decide_eq_true d⟩
  cases f with
  | inside a b => exact known pos a b d
  | oldNew a => simp [choices,List.mem_flatMap,List.mem_finRange]
  | newOld b => simp [choices,List.mem_flatMap,List.mem_finRange]
  | twoNew => simp [choices]

theorem canonical_class {k m : ℕ} (pos : 0<k) (u : Square) (f : Extension m)
    (diff : f.pair.1≠f.pair.2) :
    ∃ g∈nonloops k pos,record u g=singleName k (record u f) := by
  let a := f.pair.1.val
  let b := f.pair.2.val
  have ne : a≠b := fun h => diff (Fin.ext h)
  change ∃ g∈nonloops k pos,record u g=
    ⟨u,if a<k then a else k,if b<k then b else if a<k then k else k+1⟩
  by_cases ha : a<k
  · by_cases hb : b<k
    · let g : Extension k := .inside ⟨a,ha⟩ ⟨b,hb⟩
      exact ⟨g,among pos g (fun h => ne (congrArg (fun x : Fin k => x.val) h)),
        by simp [record,g,Extension.pair,ha,hb]⟩
    · let g : Extension k := .oldNew ⟨a,ha⟩
      exact ⟨g,among pos g (fun h => Nat.ne_of_lt ha (congrArg (fun x : Fin (k+1) => x.val) h)),
        by simp [record,g,Extension.pair,ha,hb]⟩
  · by_cases hb : b<k
    · let g : Extension k := .newOld ⟨b,hb⟩
      exact ⟨g,among pos g (fun h => Nat.ne_of_lt hb (congrArg (fun x : Fin (k+1) => x.val) h.symm)),
        by simp [record,g,Extension.pair,ha,hb]⟩
    · let g : Extension k := .twoNew
      exact ⟨g,among pos g (by simp [g,Extension.pair]),by simp [record,g,Extension.pair,ha,hb]⟩

end Levine.BookPair.PriceSearch
