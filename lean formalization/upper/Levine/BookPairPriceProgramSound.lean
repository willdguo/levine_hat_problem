import Levine.BookPairPriceOrderedLedger
import Levine.BookPairPriceProgram

/-! The elementary calculation includes the names of every genuine
nonloop extension. Its accepted prices and its disjoint suffix plans
therefore cover any physical placement of the eight arrows. -/

namespace Levine.BookPair.PriceSearch

open SevenProduct Books.EdgeSearch
open private parse_pair from Levine.BookPairPriceExpansion

set_option maxRecDepth 8192
set_option maxHeartbeats 2000000

private def stepOf {m : ℕ} (f : Extension m) : Program.Step :=
  ⟨f.pair.1.val,f.pair.2.val,f.count⟩

private theorem read_agrees (m a b : ℕ) :
    (readExtension m a b).map stepOf=Program.read m a b := by
  by_cases ha : a<m
  · by_cases hb : b<m
    · by_cases same : a=b <;> simp [readExtension,Program.read,ha,hb,same,stepOf,Extension.pair,Extension.count]
    · by_cases fresh : b=m
      · subst b; simp [readExtension,Program.read,ha,stepOf,Extension.pair,Extension.count]
      · simp [readExtension,Program.read,ha,hb,fresh]
  · by_cases fresh : a=m
    · subst a
      by_cases hb : b<m
      · simp [readExtension,Program.read,hb,stepOf,Extension.pair,Extension.count]
      · by_cases fresh : b=m+1
        · subst b; simp [readExtension,Program.read,hb,stepOf,Extension.pair,Extension.count]
        · simp [readExtension,Program.read,hb,fresh]
    · simp [readExtension,Program.read,ha,fresh]

private theorem expands {k m : ℕ} {t : PrefixEdge} {f : Extension m} (inc : f∈expansions k m t) :
    stepOf f∈Program.expansions k m (encodeEdge t) := by
  obtain ⟨a,ha,hf⟩ := List.mem_flatMap.mp inc
  obtain ⟨b,hb,eq⟩ := List.mem_filterMap.mp hf
  exact List.mem_flatMap.mpr ⟨a,ha,List.mem_filterMap.mpr ⟨b,hb,by rw [←read_agrees,eq];rfl⟩⟩

private theorem arrows {m : ℕ} {p : 0<m} {f : Extension m} (inc : f∈nonloops m p) :
    stepOf f∈Program.arrows m := by
  have dd := of_decide_eq_true (List.mem_filter.mp inc).2
  have first : f.pair.1.val<m+1 := by
    cases f with
    | inside a b => exact Nat.lt_succ_of_lt a.isLt
    | oldNew a => exact Nat.lt_succ_of_lt a.isLt
    | newOld b => exact Nat.lt_succ_self _
    | twoNew => exact Nat.lt_succ_self _
  have second : f.pair.2.val<m+2 := by
    cases f with
    | inside a b => exact Nat.lt_succ_of_lt (Nat.lt_succ_of_lt b.isLt)
    | oldNew a => exact Nat.lt_succ_of_lt (Nat.lt_succ_self _)
    | newOld b => exact Nat.lt_succ_of_lt (Nat.lt_succ_of_lt b.isLt)
    | twoNew => exact Nat.lt_succ_self _
  apply List.mem_flatMap.mpr
  exact ⟨_,List.mem_range.mpr first,List.mem_filterMap.mpr ⟨_,List.mem_range.mpr second,by
    rw [←read_agrees,parse_pair f dd];rfl⟩⟩

private theorem sublists {xs ys : List α} (h : xs.Sublist ys) : xs∈Program.sublists ys := by
  induction h with
  | slnil => simp [Program.sublists]
  | cons a _ ih => exact List.mem_append_left _ ih
  | cons₂ a _ ih => exact List.mem_append_right _ (List.mem_map.mpr ⟨_,ih,rfl⟩)

private def physicalRank (r : Program.Rank) : Ranked := ⟨numericEdge r.term,r.fee⟩

private theorem prefix_range (f : ℕ → Program.Rank) (n i : ℕ) :
    PriceLedger.rankPrefix f n i=(List.range' i n).map f := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih => rw [PriceLedger.rankPrefix,List.range'_succ,List.map_cons,ih]

private theorem order_read (L : PriceLedger) (data : Array ℕ) (u : Square) :
    (L.priority data).order u=(L.rawOrder data u).map physicalRank := by
  rw [PriceLedger.rawOrder,prefix_range,List.map_map]
  change List.ofFn (L.ranked data u)=(List.range' 0 L.singleWidth).map _
  apply List.ext_getElem
  · simp only [List.length_ofFn,List.length_map,List.length_range']
  · intro i left right
    simp only [List.getElem_ofFn,List.getElem_map,List.getElem_range',Nat.one_mul,Nat.zero_add,Function.comp_apply]
    rfl

private theorem scan_read (limit : ℤ) (old : Ranked → Bool) (raw : Program.Rank → Bool)
    (valid : ∀ r,raw r=true → old (physicalRank r)=true) (rs : List Program.Rank)
    (t : Program.scan limit raw rs=true) : scan limit old (rs.map physicalRank)=true := by
  induction rs with
  | nil => rfl
  | cons a rs ih =>
    by_cases small : a.fee≤limit
    · simp only [List.map_cons,scan,physicalRank,small,if_true]
    · have both := Bool.and_eq_true_iff.mp (show (raw a && Program.scan limit raw rs)=true from by
        simpa only [Program.scan,small,if_false] using t)
      simp only [List.map_cons,scan,physicalRank,small,if_false,Bool.and_eq_true]
      exact ⟨valid a both.1,ih both.2⟩

private theorem ranks_read (L : PriceLedger) (data : Array ℕ) (ok : L.rawRanksValid data=true) :
    L.ranksValid data=true := by
  apply List.all_eq_true.mpr
  intro u hu
  have part := Bool.and_eq_true_iff.mp (List.all_eq_true.mp ok u hu)
  refine Bool.and_eq_true_iff.mpr ⟨part.1,List.all_eq_true.mpr ?_⟩
  intro f hf
  have got := Bool.and_eq_true_iff.mp (List.all_eq_true.mp part.2 (stepOf f) (arrows hf))
  refine Bool.and_eq_true_iff.mpr ⟨decide_eq_true ?_,got.2⟩
  exact congrArg numericEdge (beq_iff_eq.mp got.1)

private theorem singles_read (L : PriceLedger) (ok : L.rawSingles=true) : L.table.singles L.model=true := by
  apply List.all_eq_true.mpr
  intro u hu
  apply List.all_eq_true.mpr
  intro f hf
  exact List.all_eq_true.mp (List.all_eq_true.mp ok u hu) (stepOf f) (arrows hf)

@[simp] private theorem slots_read (b : Program.Block) : b.physical.slots=b.slots := by cases b <;> rfl

@[simp] private theorem fee_read (L : PriceLedger) (b : Program.Block) :
    L.table.blockCost b.physical=L.rawBlockCost b := by cases b <;> rfl

private theorem tails_read (L : PriceLedger) (ok : L.rawTails=true) : L.table.tails=true := by
  apply List.all_eq_true.mpr
  intro l hl
  have got := List.all_eq_true.mp ok l (sublists (List.mem_sublists.mp hl))
  change (decide ((((L.rawBlocks l).map Program.Block.physical).flatMap Block.slots).Perm l) &&
    decide ((((L.rawBlocks l).map Program.Block.physical).map L.table.blockCost).sum≤L.rawTail l))=true
  simpa only [List.flatMap_map,List.map_map,Function.comp_def,slots_read,fee_read] using got

private theorem pair_read (L : PriceLedger) (data : Array ℕ) (u v : Square)
    (ok : L.rawTestPair data u v=true) : (L.priority data).pair L.table L.model u v=true := by
  by_cases cheap : L.rawHigh u+L.rawHigh v≤L.rawPair u v
  · change (if L.rawHigh u+L.rawHigh v≤L.rawPair u v then _ else _)=true
    rw [if_pos cheap]
  change (if L.rawHigh u+L.rawHigh v≤L.rawPair u v then _ else _)=true at ok ⊢
  rw [if_neg cheap] at ok ⊢
  rw [order_read L data u]
  refine scan_read _ _ _ ?_ _ ok
  intro a one
  apply List.all_eq_true.mpr
  intro f hf
  have first := List.all_eq_true.mp one (stepOf f) (expands hf)
  rw [order_read L data v]
  refine scan_read _ _ _ ?_ _ first
  intro b two
  apply List.all_eq_true.mpr
  intro g hg
  exact List.all_eq_true.mp two (stepOf g) (expands hg)

private theorem check_read (L : PriceLedger) (data : Array ℕ) (fuel m : ℕ) (pre : List PrefixEdge)
    (todo : List Square) (spent : ℤ)
    (ok : L.rawCheck data fuel m (pre.map encodeEdge) todo spent=true) :
    (L.priority data).check L.table L.model fuel m pre todo spent=true := by
  induction fuel generalizing m pre todo spent with
  | zero => exact ok
  | succ fuel ih =>
    by_cases cheap : spent+L.rawTail todo≤Program.target
    · change (if spent+L.rawTail todo≤Program.target then _ else _)=true
      rw [if_pos cheap]
    change (if spent+L.rawTail todo≤Program.target then _ else _)=true at ok ⊢
    rw [if_neg cheap] at ok ⊢
    let u := L.rawNext (pre.map encodeEdge)
    by_cases valid : u∈todo ∧ 0<m
    · change (if u∈todo ∧ 0<m then _ else _)=true at ok ⊢
      rw [if_pos valid] at ok ⊢
      rw [order_read]
      refine scan_read _ _ _ ?_ _ ok
      intro a one
      apply List.all_eq_true.mpr
      intro f hf
      have first := List.all_eq_true.mp one (stepOf f) (expands hf)
      let t := record u f
      have names : (pre++[t]).map encodeEdge=pre.map encodeEdge++[(stepOf f).edge u] := by simp [t];rfl
      change (match L.rawCost ((pre++[t]).map encodeEdge) with
        | none => false | some z => (L.priority data).check L.table L.model fuel f.count (pre++[t]) (todo.erase u) z)=true
      change (match L.rawCost (pre.map encodeEdge++[(stepOf f).edge u]) with
        | none => false | some z => L.rawCheck data fuel f.count (pre.map encodeEdge++[(stepOf f).edge u]) (todo.erase u) z)=true at first
      rw [←names] at first
      cases cost : L.rawCost ((pre++[t]).map encodeEdge) with
      | none => simp only [cost,Bool.false_eq_true] at first
      | some h => simpa only [cost] using ih _ _ _ h (by simpa only [cost] using first)
    · change (if u∈todo ∧ 0<m then _ else _)=true at ok
      simp only [valid,if_false,Bool.false_eq_true] at ok

private theorem direct_read (L : PriceLedger) (test : Square → Square → Bool)
    (valid : ∀ u v,test u v=true → L.table.pairTest L.model u v=true)
    (ok : L.rawDirect test=true) : L.table.direct L.model=true := by
  simp only [PriceLedger.rawDirect,Bool.and_eq_true,decide_eq_true_eq] at ok
  simp only [Table.direct,Bool.and_eq_true,decide_eq_true_eq]
  obtain ⟨⟨⟨cap,singles⟩,perm⟩,pair⟩ := ok
  refine ⟨⟨⟨?_,singles_read L singles⟩,?_⟩,?_⟩
  · change (((L.rawBlocks _).map Program.Block.physical).map L.table.blockCost).sum≤_
    simpa only [List.map_map,Function.comp_def,fee_read] using cap
  · change (((L.rawBlocks _).map Program.Block.physical).flatMap Block.slots).Perm _
    simpa only [List.flatMap_map,Function.comp_def,slots_read] using perm
  · apply List.all_eq_true.mpr
    intro b hb
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hb
    have v := List.all_eq_true.mp pair a ha
    cases a with
    | single u => rfl
    | pair u w => exact valid u w v

/-- A fixed singleton partition pays for every assignment of the eight arrows. -/
theorem PriceLedger.accepted_of_rawSingletons (L : PriceLedger) (ok : L.rawSingletons=true) :
    L.accepted=true := by
  rw [PriceLedger.accepted,Bool.or_eq_true]
  exact Or.inl (direct_read L _ (by simp) ok)

/-- All pair exceptions and all adaptive prefixes in the normalized search have
been tested. Each actual placement follows one of the verified branches. -/
theorem PriceLedger.accepted_of_raw (L : PriceLedger) (data : Array ℕ) (ok : L.rawAccepted data=true) :
    L.accepted=true := by
  obtain ⟨ranks,rest⟩ := Bool.and_eq_true_iff.mp ok
  have V := L.priority_valid data (ranks_read L data ranks)
  have pairs u v (h : L.rawTestPair data u v=true) := (L.priority data).pair_sound V u v (pair_read L data u v h)
  rw [PriceLedger.accepted,Bool.or_eq_true]
  rw [Bool.or_eq_true] at rest
  rcases rest with direct|searched
  · exact Or.inl (direct_read L _ pairs direct)
  · simp only [Bool.and_eq_true] at searched
    right
    simp only [PriceLedger.covered,Bool.and_eq_true]
    refine ⟨⟨⟨singles_read L searched.1.1.1,?_⟩,tails_read L searched.1.2⟩,
      (L.priority data).check_sound V 8 _ [] _ _ (check_read L data 8 _ [] _ _ searched.2)⟩
    apply List.all_eq_true.mpr
    intro u hu
    apply List.all_eq_true.mpr
    intro v hv
    exact pairs u v (List.all_eq_true.mp (List.all_eq_true.mp searched.1.1.2 u hu) v hv)

/-- The finite witness assigns a physical normalized price for every placement
of all eight directed arrows, including placements with fresh hats. -/
theorem PriceLedger.priced_of_certificate (L : PriceLedger) (D : Diagram) (same : D.last=L.last)
    (certificate : L.Certificate)
    (scores : ∀ i,Supported D (L.ticket i).terms (L.ticket i).price (L.ticket i).ceiling) : D.Priced := by
  refine L.priced_of_accepted D same ?_ scores
  rcases certificate with fixed|⟨data,search⟩
  · exact L.accepted_of_rawSingletons fixed
  · exact L.accepted_of_raw data search

end Levine.BookPair.PriceSearch
