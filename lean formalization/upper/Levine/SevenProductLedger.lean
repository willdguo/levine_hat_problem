import Levine.SevenProductRay
import Levine.SevenProductSearch
import Levine.SevenProductRestriction

/-! A price table records the ordered slots and endpoint names, the
quarter-price, and its verified integer upper. Binary search proposes a
row; equality of its decoded edge list is checked before the row is used. -/

namespace Levine.SevenProduct
open CutSpace FiniteGame

structure Ticket where
  tag : ℕ
  extra : Extra
  quarterPrice : ℕ
  ceiling : ℤ
  deriving DecidableEq

def tag : List Term → ℕ
  | [] => 1
  | t::ts => 4096*tag ts + 256*t.slot.val+16*t.source+t.target

def unpack : ℕ → ℕ → List Term
  | 0,_ => []
  | d+1,z => if z=1 then [] else
    ⟨Fin.ofNat 8 (z/256%16),(z/16)%16,z%16⟩ :: unpack d (z/4096)

def Ticket.ray (t : Ticket) : Ray := ⟨t.extra,unpack 8 t.tag,t.quarterPrice,t.ceiling⟩

def Ticket.valid (k : Fin 30) (t : Ticket) : Bool :=
  (hats t.extra == needed t.ray.terms) && t.ray.Passes k

def Ray.Supported (r : Ray) (k : Fin 30) : Prop :=
  2≤r.price ∧ 5*(2^(11-hats r.extra):ℤ)*r.upperSum k-1792*(r.price:ℤ)*2048≤r.ceiling

def Ticket.Valid (k : Fin 30) (t : Ticket) : Prop :=
  hats t.extra=needed t.ray.terms ∧ t.ray.Supported k

theorem Ticket.valid_sound (k : Fin 30) (t : Ticket) (h : t.valid k=true) : t.Valid k := by
  simp only [valid,Bool.and_eq_true,beq_iff_eq] at h
  exact ⟨h.1,t.ray.sound k h.2⟩

structure Ledger where
  rows : Array Ticket
  order : List Square
  high : Square → ℤ
  singleCosts : Square → ℕ

def Ledger.find (L : Ledger) (key : ℕ) : ℕ → ℕ → ℕ → Option {t // t∈L.rows}
  | 0,_,_ => none
  | d+1,lo,hi =>
    let mid := (lo+hi)/2
    if h : mid<L.rows.size then
      let e := L.rows[mid]
      if e.tag=key then some ⟨e,Array.getElem_mem h⟩ else
      if e.tag<key then L.find key d (mid+1) hi else L.find key d lo mid
    else none

private def Ledger.atRow (L : Ledger) (i : ℕ) : Option {t // t∈L.rows} :=
  if h : i<L.rows.size then some ⟨L.rows[i],Array.getElem_mem h⟩ else none

private def singleIndex (t : Term) : ℕ :=
  let i := t.source
  let j := t.target
  let pos := if i = 0 then j else if i < 7 then 8 + 7 * (i-1) + (if j < i then j else j-1)
    else 50 + (if j = 8 then 7 else j)
  58 * t.slot.val + pos

def Ledger.get (L : Ledger) (ts : List Term) : Option {t // t∈L.rows} :=
  let row := match ts with
    | [t] => L.atRow (singleIndex t)
    | _ => L.find (tag ts) 12 0 L.rows.size
  row.filter fun t => t.val.ray.terms==ts

private def canonicalSingle (t : Term) : Bool :=
  decide (t.source<8 ∧ t.target<9) && (reducePair t.source t.target == (t.source,t.target))

private def Ledger.singleCost (L : Ledger) (t : Term) : ℤ :=
  ((((L.singleCosts t.slot) >>> (24*(singleIndex t%58)))%16777216:ℕ):ℤ)-1048576

def Ledger.singleLink (L : Ledger) : Bool :=
  (List.finRange 8).all fun u => (List.finRange 8).all fun i => (List.finRange 9).all fun j =>
    let t := (⟨u,i.val,j.val⟩ : Term)
    !canonicalSingle t || ((L.get [t]).map (fun x => x.val.ceiling) == some (L.singleCost t))

def Ledger.amount (L : Ledger) (ts : List Term) : Option ℤ :=
  match ts with
  | [t] => if canonicalSingle t then some (L.singleCost t) else none
  | _ => (L.get ts).map fun t => t.val.ceiling

private theorem Ledger.get_of_amount (L : Ledger) (link : L.singleLink=true) (ts : List Term) (c : ℤ)
    (h : L.amount ts=some c) : (L.get ts).map (fun x => x.val.ceiling)=some c := by
  cases ts with
  | nil => exact h
  | cons t tail =>
    cases tail with
    | cons v rest => exact h
    | nil =>
      by_cases z : canonicalSingle t=true
      · have valid := z
        simp only [canonicalSingle,Bool.and_eq_true,decide_eq_true_eq] at valid
        let i : Fin 8 := ⟨t.source,valid.1.1⟩
        let j : Fin 9 := ⟨t.target,valid.1.2⟩
        have q := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp link t.slot
          (List.mem_finRange t.slot)) i (List.mem_finRange i)) j (List.mem_finRange j)
        change (!canonicalSingle t || ((L.get [t]).map (fun x => x.val.ceiling) == some (L.singleCost t)))=true at q
        simp only [z,Bool.not_true,Bool.false_or,beq_iff_eq] at q
        rw [q]
        simpa only [amount,z,if_true] using h
      · have no : canonicalSingle t=false := Bool.eq_false_iff.mpr z
        simp [amount,no] at h

def Ledger.search (L : Ledger) : Search where
  cost := L.amount
  high := L.high
  target := 4194304

structure Ledger.Verified (L : Ledger) (k : Fin 30) : Prop where
  valid : ∀ t∈L.rows,t.Valid k
  order : L.order.Perm (List.finRange 8)
  link : L.singleLink=true
  single : L.search.singles=true
  priced : L.search.check L.order 7 [] 0=true

structure Located (k : Fin 30) {n : ℕ} (core : Fin 7 ↪ Fin n) (edges : Square → Fin n × Fin n) where
  ray : Ray
  price : ray.Supported k
  e : Fin (hats ray.extra) ↪ Fin n
  agrees : Named core edges e ray.terms

def locatedSlots {k n} {core : Fin 7 ↪ Fin n} {edges : Square → Fin n × Fin n}
    (p : Located k core edges) := p.ray.terms.map Term.slot

def pays {k : Fin 30} {n : ℕ} (core : Fin 7 ↪ Fin n) (edges : Square → Fin n × Fin n) (l : List Square) (cost : ℤ) : Prop :=
  ∃ a : List (Located k core edges), a.flatMap locatedSlots=l ∧ (a.map (fun j => j.ray.ceiling)).sum≤cost

private theorem Ledger.model {k : Fin 30} (L : Ledger) (V : L.Verified k)
    {n : ℕ} (core : Fin 7 ↪ Fin n) (edges : Square → Fin n × Fin n) :
    L.search.Model core edges (pays (k:=k) core edges) where
  empty := ⟨[],rfl,le_rfl⟩
  mono := by
    rintro _ _ _ ⟨a,ha,h⟩ hb
    exact ⟨a,ha,h.trans hb⟩
  append := by
    rintro _ _ _ _ ⟨a,ha,h⟩ ⟨b,hb,g⟩
    exact ⟨a++b,by simp only [List.flatMap_append,ha,hb],by
      simpa only [List.map_append,List.sum_append] using add_le_add h g⟩
  offer e ts c named h := by
    have h := L.get_of_amount V.link ts c h
    cases eq : L.get ts with
    | none => simp [eq] at h
    | some t =>
      simp only [eq,Option.map_some,Option.some.injEq] at h
      have mem : t.val.ray.terms=ts := by
        have hf := (Option.filter_eq_some_iff.mp eq).2
        exact beq_iff_eq.mp hf
      have checked := V.valid t.val t.property
      have width : hats t.val.ray.extra=needed ts := checked.1.trans (congrArg needed mem)
      let e' := (finCongr width).toEmbedding.trans (takeNamed e named.needed_le)
      have placed : Named core edges e' t.val.ray.terms := by
        have M := named.trim
        constructor
        · intro i
          obtain ⟨j,v,hj⟩ := M.1 i
          exact ⟨(finCongr width).symm j,v,hj⟩
        · intro a ha
          obtain ⟨i,j,hi,hj,arr⟩ := M.2 a (mem ▸ ha)
          exact ⟨(finCongr width).symm i,(finCongr width).symm j,hi,hj,arr⟩
      let offer : Located k core edges := ⟨t.val.ray,checked.2,e',placed⟩
      exact ⟨[offer],by simp [offer,locatedSlots,mem],by simpa only [List.map_cons,List.map_nil,
        List.sum_cons,List.sum_nil,add_zero] using h.le⟩

theorem Ledger.allocate {k : Fin 30} (L : Ledger) (V : L.Verified k) {n : ℕ}
    (core : Fin 7 ↪ Fin n) (edges : Square → Fin n × Fin n) :
    ∃ a : List (Located k core edges), (a.flatMap locatedSlots).Perm (List.finRange 8) ∧
      (a.map (fun j => j.ray.ceiling)).sum≤4194304 := by
  obtain ⟨a,slots,budget⟩ := L.search.covers (L.model V core edges) V.single L.order V.priced
  exact ⟨a,slots ▸ V.order,budget⟩

end Levine.SevenProduct
