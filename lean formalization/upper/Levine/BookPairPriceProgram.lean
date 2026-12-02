import Levine.BookPairHashLookup

/-! The finite search uses only lists and integers. Each candidate
price is accepted after all of its ordered arrow endpoints match.
The geometric interpretation of these calculations is proved separately. -/

namespace Levine.BookPair.PriceSearch

namespace Program

abbrev Edge := Fin 8 × Nat × Nat

structure Step where
  head : Nat
  tail : Nat
  count : Nat

def Step.edge (s : Step) (u : Fin 8) : Edge := (u,s.head,s.tail)

def read (m a b : Nat) : Option Step :=
  if a<m then
    if b<m then if a=b then none else some ⟨a,b,m⟩
    else if b=m then some ⟨a,b,m+1⟩ else none
  else if a=m then
    if b<m then some ⟨a,b,m+1⟩ else if b=m+1 then some ⟨a,b,m+2⟩ else none
  else none

def endpoints (k m v : Nat) : List Nat :=
  if v<k then [v] else List.range' k (m+2-k)

def expansions (k m : Nat) (t : Edge) : List Step :=
  (endpoints k m t.2.1).flatMap fun a => (endpoints k m t.2.2).filterMap (read m a)

def arrows (k : Nat) : List Step :=
  (List.range (k+1)).flatMap fun a => (List.range (k+2)).filterMap (read k a)

def tag : List Edge → Nat
  | [] => 1
  | t::ts => 2048*tag ts+256*t.1.val+16*t.2.1+t.2.2

def bounded : Nat → List Edge → Bool
  | _,[] => true
  | 0,_::_ => false
  | fuel+1,t::ts => decide (t.2.1<16 ∧ t.2.2<16) && bounded fuel ts

def field (data : Array Nat) (bits packet j : Nat) : Nat :=
  (data[j/packet]! >>> (bits*(j%packet)))%2^bits

inductive Block where
  | single (u : Fin 8)
  | pair (u v : Fin 8)

def Block.slots : Block → List (Fin 8)
  | .single u => [u]
  | .pair u v => [u,v]

def blocks : Nat → Nat → List Block
  | 0,_ => []
  | fuel+1,z =>
    let a := z%128
    if a=0 then [] else
      (if a≤8 then Block.single (Fin.ofNat 8 (a-1)) else
        Block.pair (Fin.ofNat 8 ((a-9)/8)) (Fin.ofNat 8 (a-9)))::blocks fuel (z >>> 7)

def mask (l : List (Fin 8)) : Nat := l.foldl (fun z u => z ||| (1 <<< u.val)) 0

def sublists : List α → List (List α)
  | [] => [[]]
  | x::xs => let ss := sublists xs; ss++ss.map (x::·)

def within (prior : Int) (cost : Option Int) (cap : Int) : Bool :=
  match cost with
  | none => false
  | some v => decide (prior+v≤cap)

structure Rank where
  term : Edge
  fee : Int

def scan (allowed : Int) (test : Rank → Bool) : List Rank → Bool
  | [] => true
  | a::xs => if a.fee≤allowed then true else test a && scan allowed test xs

def target : Int := 1536*1048576

end Program

namespace PriceLedger
open Program

private def binaryIndex (L : PriceLedger) (key : Nat) : Nat → Nat → Nat → Option Nat
  | 0,_,_ => none
  | fuel+1,lo,hi =>
    let m := (lo+hi)/2
    if m<L.jointCount then
      let z := L.jointCell m >>> 35
      if z=key then some m else if z<key then L.binaryIndex key fuel (m+1) hi
      else L.binaryIndex key fuel lo m
    else none

def proposed (L : PriceLedger) (ts : List Edge) : Option Nat :=
  match ts with
  | [] => none
  | [t] =>
    let a := t.2.1
    let b := t.2.2
    let j := t.1.val*L.singleWidth+a*L.count+(if b<a then b else b-1)
    if j<8*L.singleWidth then some j else none
  | _ => do
    let key := tag ts
    let j ← if L.hashReady then L.hashJoint key else L.binaryIndex key 24 0 L.jointCount
    if j<L.jointCount then some (8*L.singleWidth+j) else none

def rawTermsAgree (L : PriceLedger) (j : Nat) (ts : List Edge) : Bool :=
  if j<8*L.singleWidth then (L.numericTicket j).terms==ts
  else bounded 8 ts && ((L.numericCell j >>> 35)==tag ts)

def rawLookup (L : PriceLedger) (ts : List Edge) : Option (Fin L.ticketCount) := do
  let j ← L.proposed ts
  if h : j<L.ticketCount then
    if L.rawTermsAgree j ts then some ⟨j,h⟩ else none
  else none

def rawCost (L : PriceLedger) (ts : List Edge) : Option Int :=
  (L.rawLookup ts).map fun i => (L.numericTicket i.val).ceiling

def rawBound (L : PriceLedger) (j : Nat) : Int :=
  128*(Int.ofNat (field L.bounds 32 32 j)-33554432)

def rawHigh (L : PriceLedger) (u : Fin 8) : Int := L.rawBound u.val

def rawPair (L : PriceLedger) (u v : Fin 8) : Int := L.rawBound (8+8*u.val+v.val)

def rawBlocks (L : PriceLedger) (l : List (Fin 8)) : List Block :=
  blocks 8 (field L.suffixes 88 16 (mask l) >>> 32)

def rawTail (L : PriceLedger) (l : List (Fin 8)) : Int :=
  128*(Int.ofNat (field L.suffixes 88 16 (mask l)%4294967296)-33554432)

def rawNext (L : PriceLedger) (ts : List Edge) : Fin 8 :=
  match ts with
  | [] => L.rootSlot
  | _ => match L.proposed ts with
    | none => 0
    | some j => Fin.ofNat 8 (L.numericCell j >>> 32)

def rawBlockCost (L : PriceLedger) : Block → Int
  | .single u => L.rawHigh u
  | .pair u v => L.rawPair u v

def rawRankCode (L : PriceLedger) (data : Array Nat) (u : Fin 8) (i : Nat) : Nat :=
  field data 16 64 (u.val*L.singleWidth+i)

def rawRankAt (L : PriceLedger) (data : Array Nat) (u : Fin 8) (i : Nat) : Rank :=
  let packets := (8*L.singleWidth+63)/64
  if packets<data.size then
    let k := u.val*L.singleWidth+i
    let z := (data[packets+k/64]! >>> (32*(k%64)))%4294967296
    ⟨(u,(z >>> 4)%16,z%16),128*(Int.ofNat (z >>> 8)-2097152)⟩
  else
    let k := L.rawRankCode data u i%256
    let r := L.numericTicket (u.val*L.singleWidth+k)
    ⟨r.terms.headD (0,0,0),r.ceiling⟩

def rawRank (L : PriceLedger) (data : Array Nat) (u : Fin 8) (i : Fin L.singleWidth) : Rank :=
  L.rawRankAt data u i.val

def rankPrefix (f : Nat → Rank) : Nat → Nat → List Rank
  | 0,_ => []
  | n+1,i => f i::rankPrefix f n (i+1)

def rawOrder (L : PriceLedger) (data : Array Nat) (u : Fin 8) : List Rank :=
  rankPrefix (L.rawRankAt data u) L.singleWidth 0

def rawInverse (L : PriceLedger) (data : Array Nat) (t : Edge) : Fin L.singleWidth :=
  let a := t.2.1
  let b := t.2.2
  let id := a*L.count+(if b<a then b else b-1)
  ⟨(L.rawRankCode data t.1 id >>> 8)%L.singleWidth,Nat.mod_lt _ (Nat.zero_lt_succ _)⟩

def rawRanksValid (L : PriceLedger) (data : Array Nat) : Bool :=
  (List.finRange 8).all fun u =>
    ((List.finRange (L.count*L.count+L.count)).all fun i =>
      decide ((L.rawRank data u i.succ).fee≤(L.rawRank data u i.castSucc).fee)) &&
    (arrows L.count).all fun f =>
      let t := f.edge u
      let r := L.rawRank data u (L.rawInverse data t)
      (r.term==t) && (L.rawCost [t]==some r.fee)

def rawSingles (L : PriceLedger) : Bool :=
  (List.finRange 8).all fun u => (arrows L.count).all
    fun f => within 0 (L.rawCost [f.edge u]) (L.rawHigh u)

def rawTails (L : PriceLedger) : Bool :=
  (sublists (List.finRange 8)).all fun l =>
    let bs := L.rawBlocks l
    decide ((bs.flatMap Block.slots).Perm l) && decide ((bs.map L.rawBlockCost).sum≤L.rawTail l)

def rawTestPair (L : PriceLedger) (data : Array Nat) (u v : Fin 8) : Bool :=
  let B := L.rawPair u v
  if L.rawHigh u+L.rawHigh v≤B then true else
    scan (B-L.rawHigh v) (fun a => (expansions L.count L.count a.term).all fun f =>
      scan (B-a.fee) (fun b => (expansions L.count f.count b.term).all fun g =>
        within 0 (L.rawCost [f.edge u,g.edge v]) B) (L.rawOrder data v)) (L.rawOrder data u)

def rawCheck (L : PriceLedger) (data : Array Nat) : Nat → Nat → List Edge → List (Fin 8) → Int → Bool
  | 0,_,_,todo,spent => decide (spent+L.rawTail todo≤target)
  | fuel+1,m,pre,todo,spent =>
    if spent+L.rawTail todo≤target then true else
      let u := L.rawNext pre
      let rest := todo.erase u
      if u∈todo ∧ 0<m then
        scan (target-L.rawTail rest-spent) (fun a => (expansions L.count m a.term).all fun f =>
          let p := pre++[f.edge u]
          match L.rawCost p with
          | none => false
          | some z => L.rawCheck data fuel f.count p rest z) (L.rawOrder data u)
      else false

def rawDirect (L : PriceLedger) (test : Fin 8 → Fin 8 → Bool) : Bool :=
  let all := List.finRange 8
  let bs := L.rawBlocks all
  decide ((bs.map L.rawBlockCost).sum≤target) && L.rawSingles &&
    decide ((bs.flatMap Block.slots).Perm all) &&
    bs.all (fun b => match b with | .single _ => true | .pair u v => test u v)

def rawAccepted (L : PriceLedger) (data : Array Nat) : Bool :=
  L.rawRanksValid data && (L.rawDirect (L.rawTestPair data) ||
    (L.rawSingles && (List.finRange 8).all (fun u => (List.finRange 8).all (L.rawTestPair data u)) &&
    L.rawTails && L.rawCheck data 8 L.count [] (List.finRange 8) 0))

def rawSingletons (L : PriceLedger) : Bool := L.rawDirect (fun _ _ => false)

/-- An exhaustive search may use a fixed partition into singleton arrows,
or a decreasing list of singleton caps for each of its eight choices. -/
def Certificate (L : PriceLedger) : Prop :=
  L.rawSingletons=true ∨ ∃ data,L.rawAccepted data=true

end PriceLedger
end Levine.BookPair.PriceSearch
