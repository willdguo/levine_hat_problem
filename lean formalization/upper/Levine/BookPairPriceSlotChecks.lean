import Levine.BookPairPriceProgramCuts

/-! The same singleton lookup verifies its place in the sorted order and
its upper bound. The fixed-partition and adaptive proofs can use both
facts without reading that ticket a second time. -/

namespace Levine.BookPair.PriceSearch.PriceLedger

open Program

theorem eight {p : Fin 8 → Bool}
    (h0 : p 0=true) (h1 : p 1=true) (h2 : p 2=true) (h3 : p 3=true)
    (h4 : p 4=true) (h5 : p 5=true) (h6 : p 6=true) (h7 : p 7=true) :
    (List.finRange 8).all p=true := by
  have eq : List.finRange 8=[0,1,2,3,4,5,6,7] := by decide +kernel
  simp only [eq,List.all_cons,List.all_nil,h0,h1,h2,h3,h4,h5,h6,h7,Bool.true_and]

theorem sixteen {p : Fin 16 → Bool}
    (h0 : p 0=true) (h1 : p 1=true) (h2 : p 2=true) (h3 : p 3=true)
    (h4 : p 4=true) (h5 : p 5=true) (h6 : p 6=true) (h7 : p 7=true)
    (h8 : p 8=true) (h9 : p 9=true) (h10 : p 10=true) (h11 : p 11=true)
    (h12 : p 12=true) (h13 : p 13=true) (h14 : p 14=true) (h15 : p 15=true) :
    (List.finRange 16).all p=true := by
  have eq : List.finRange 16=[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15] := by decide +kernel
  simp only [eq,List.all_cons,List.all_nil,h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12,h13,h14,h15,Bool.true_and]


def sortedSlot (L : PriceLedger) (data : Array Nat) (u : Fin 8) : Bool :=
  (List.finRange (L.count*L.count+L.count)).all fun i =>
    decide ((L.rawRank data u i.succ).fee≤(L.rawRank data u i.castSucc).fee)

def coveredSlot (L : PriceLedger) (data : Array Nat) (u : Fin 8) : Bool :=
  (arrows L.count).all fun f =>
    let t := f.edge u
    let r := L.rawRank data u (L.rawInverse data t)
    (r.term==t) && (L.rawCost [t]==some r.fee) && decide (r.fee≤L.rawHigh u)

def slotChecks (L : PriceLedger) (data : Array Nat) : Bool :=
  (List.finRange 8).all fun u => L.sortedSlot data u && L.coveredSlot data u

theorem slotChecks_sound (L : PriceLedger) (data : Array Nat) (pass : L.slotChecks data=true) :
    L.rawRanksValid data=true ∧ L.rawSingles=true := by
  constructor
  · apply List.all_eq_true.mpr
    intro u hu
    have h := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass u hu)
    refine Bool.and_eq_true_iff.mpr ⟨h.1,List.all_eq_true.mpr ?_⟩
    intro f hf
    exact (Bool.and_eq_true_iff.mp (List.all_eq_true.mp h.2 f hf)).1
  · apply List.all_eq_true.mpr
    intro u hu
    have h := Bool.and_eq_true_iff.mp (List.all_eq_true.mp pass u hu)
    apply List.all_eq_true.mpr
    intro f hf
    have check := Bool.and_eq_true_iff.mp (List.all_eq_true.mp h.2 f hf)
    have equal := beq_iff_eq.mp (Bool.and_eq_true_iff.mp check.1).2
    change within 0 (L.rawCost [f.edge u]) (L.rawHigh u)=true
    rw [equal]
    change decide (0+_≤L.rawHigh u)=true
    simpa only [Int.zero_add] using check.2

def fixedBlocks (L : PriceLedger) (data : Array Nat) : Bool :=
  let all := List.finRange 8
  let bs := L.rawBlocks all
  decide ((bs.map L.rawBlockCost).sum≤target) && decide ((bs.flatMap Block.slots).Perm all) &&
    bs.all (fun b => match b with | .single _ => true | .pair u v => L.rawTestPair data u v)

theorem certificate_fixed (L : PriceLedger) (data : Array Nat)
    (slots : L.slotChecks data=true) (blocks : L.fixedBlocks data=true) : L.Certificate := by
  obtain ⟨ranked,singles⟩ := L.slotChecks_sound data slots
  refine Or.inr ⟨data,Bool.and_eq_true_iff.mpr ⟨ranked,Bool.or_eq_true_iff.mpr (Or.inl ?_)⟩⟩
  simp only [fixedBlocks,Bool.and_eq_true_iff] at blocks
  simp only [rawDirect,Bool.and_eq_true_iff]
  exact ⟨⟨⟨blocks.1.1,singles⟩,blocks.1.2⟩,blocks.2⟩

def searchHeader (L : PriceLedger) (data : Array Nat) : Bool :=
  L.slotChecks data &&
    (List.finRange 8).all (fun u => (List.finRange 8).all (L.rawTestPair data u)) && L.rawTails

theorem certificate_search (L : PriceLedger) (data : Array Nat) (header : L.searchHeader data=true)
    (root : L.rootPosition.Tested L data) : L.Certificate := by
  refine L.certificate_from_root data ?_ root
  simp only [searchHeader,Bool.and_eq_true_iff] at header
  obtain ⟨ranked,singles⟩ := L.slotChecks_sound data header.1.1
  simp only [rootHeader,Bool.and_eq_true_iff]
  exact ⟨⟨⟨ranked,singles⟩,header.1.2⟩,header.2⟩

/-- The sixteen batches partition the list of the 256 possible remaining slot sets. -/
def tailWindow (L : PriceLedger) (group : Fin 16) : Bool :=
  (((sublists (List.finRange 8)).drop (16*group.val)).take 16).all fun l =>
    let bs := L.rawBlocks l
    decide ((bs.flatMap Block.slots).Perm l) && decide ((bs.map L.rawBlockCost).sum≤L.rawTail l)

private theorem tails_of_windows (L : PriceLedger) (oks : (List.finRange 16).all L.tailWindow=true) :
    L.rawTails=true := by
  apply List.all_eq_true.mpr
  intro l member
  obtain ⟨i,hi,same⟩ := List.mem_iff_getElem.mp member
  let xs := sublists (List.finRange 8)
  have full : xs.length=256 := by decide +kernel
  have ih : i<256 := by simpa only [←full] using hi
  let group : Fin 16 := ⟨i/16,by omega⟩
  have among : ∀ j : Fin 16,j∈List.finRange 16 := by decide +kernel
  apply List.all_eq_true.mp (List.all_eq_true.mp oks group (among group)) l
  apply List.mem_iff_getElem.mpr
  have size : i%16<((xs.drop (16*group.val)).take 16).length := by
    simp only [List.length_take,List.length_drop,full,group]
    omega
  refine ⟨i%16,size,?_⟩
  simp only [List.getElem_take,List.getElem_drop]
  have address : 16*group.val+i%16=i := by dsimp [group];omega
  simpa only [address] using same

theorem header_of_parts (L : PriceLedger) (data : Array Nat) (slots : L.slotChecks data=true)
    (pairs : (List.finRange 8).all (fun u => (List.finRange 8).all (L.rawTestPair data u))=true)
    (tails : (List.finRange 16).all L.tailWindow=true) : L.searchHeader data=true :=
  Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨slots,pairs⟩,L.tails_of_windows tails⟩

end Levine.BookPair.PriceSearch.PriceLedger
