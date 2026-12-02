import Levine.BookPairAllocation
import Levine.BookPairEdgeNames
import Mathlib.Data.List.Sublists

/-! Uniform prices for one or two still-unassigned slots bound a
suffix of any search branch. A two-slot price uses either the two
singleton allowances or a joint certificate for the actual endpoints. -/

namespace Levine.BookPair.PriceSearch

open FiniteGame SevenProduct Books.EdgeSearch
open scoped BigOperators Classical

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

inductive Block where
  | single (u : Square)
  | pair (u v : Square)
  deriving DecidableEq

def Block.slots : Block → List Square
  | .single u => [u]
  | .pair u v => [u,v]

structure Table where
  cost : List PrefixEdge → Option ℤ
  high : Square → ℤ
  pair : Square → Square → ℤ
  plan : List Square → List Block
  tail : List Square → ℤ
  next : List PrefixEdge → Square

def Table.Rows (T : Table) (D : Diagram) : Prop :=
  ∀ ts h,T.cost ts=some h → ∃ p,Supported D ts p h

theorem Table.offer {T : Table} {D : Diagram} (valid : T.Rows D)
    {m n : ℕ} {c : Fin D.count ↪ Fin n} {e : Fin m ↪ Fin n} {ed : Square → Fin n × Fin n}
    {ts : List PrefixEdge} {h : ℤ} (loc : Located c e ed ts) (hit : T.cost ts=some h) :
    Pays D c ed (ts.map PrefixEdge.slot) h := by
  obtain ⟨p,hp⟩ := valid ts h hit
  obtain ⟨a,sa,ca⟩ := offer_of_supported loc hp
  exact ca ▸ sa ▸ pays_one a

def within (prior : ℤ) (cost : Option ℤ) (target : ℤ) : Bool :=
  match cost with
  | none => false
  | some h => decide (prior+h≤target)

theorem within_sound {prior target : ℤ} {cost : Option ℤ} (ok : within prior cost target=true) :
    ∃ h,cost=some h ∧ prior+h≤target := by
  cases cost with
  | none => contradiction
  | some h => exact ⟨h,rfl,of_decide_eq_true ok⟩

def Table.singles (T : Table) (D : Diagram) : Bool :=
  (List.finRange 8).all fun u => (nonloops D.count (Nat.zero_lt_succ _)).all
    fun f => within 0 (T.cost [record u f]) (T.high u)

private theorem extension_pos {k : ℕ} (h : 0<k) (f : Extension k) : 0<f.count := by
  cases f <;> simp_all [Extension.count]

def Table.pairTest (T : Table) (D : Diagram) (u v : Square) : Bool :=
  let B := T.pair u v
  if T.high u+T.high v≤B then true else
    (nonloops D.count (Nat.zero_lt_succ _)).all fun f =>
      let t := record u f
      match T.cost [t] with
      | none => false
      | some x => if x+T.high v≤B then true else
        (nonloops f.count (extension_pos (Nat.zero_lt_succ D.last) f)).all fun g =>
          let s := record v g
          within x (T.cost [singleName D.count s]) B || within 0 (T.cost [t,s]) B

def Table.pairs (T : Table) (D : Diagram) : Bool :=
  (List.finRange 8).all fun u => (List.finRange 8).all fun v => T.pairTest D u v

def Table.blockCost (T : Table) : Block → ℤ
  | .single u => T.high u
  | .pair u v => T.pair u v

def Table.tails (T : Table) : Bool :=
  (List.finRange 8).sublists.all fun l =>
    decide (((T.plan l).flatMap Block.slots).Perm l) &&
    decide (((T.plan l).map T.blockCost).sum≤T.tail l)

theorem Table.single_high {T : Table} {D : Diagram} (rows : T.Rows D) (test : T.singles D=true)
    {m : ℕ} (c : Fin D.count ↪ Fin m) (ed : Square → Fin m × Fin m)
    (different : ∀ u,(ed u).1≠(ed u).2) (u : Square) : Pays D c ed [u] (T.high u) := by
  obtain ⟨f,hf,e,loc⟩ := place_next (start c ed) (Nat.zero_lt_succ D.last) u (different u)
  have h := List.all_eq_true.mp (List.all_eq_true.mp test u (List.mem_finRange u)) f hf
  obtain ⟨price,hit,le⟩ := within_sound h
  exact (T.offer rows loc hit).mono (by simpa only [zero_add] using le)

theorem Table.pair_of_test {T : Table} {D : Diagram} (rows : T.Rows D) (s : T.singles D=true)
    {m : ℕ} (c : Fin D.count ↪ Fin m) (ed : Square → Fin m × Fin m)
    (different : ∀ u,(ed u).1≠(ed u).2) (u v : Square) (test : T.pairTest D u v=true) :
    Pays D c ed [u,v] (T.pair u v) := by
  let B := T.pair u v
  by_cases trivial : T.high u+T.high v≤T.pair u v
  · exact ((T.single_high rows s c ed different u).append (T.single_high rows s c ed different v)).mono trivial
  simp only [Table.pairTest,trivial,if_false] at test
  obtain ⟨f,hf,e,loc⟩ := place_next (start c ed) (Nat.zero_lt_succ D.last) u (different u)
  let t := record u f
  have branch := List.all_eq_true.mp test f hf
  cases hit : T.cost [t] with
  | none => simp only [show record u f=t from rfl,hit,Bool.false_eq_true] at branch
  | some x =>
    have first : Pays D c ed [u] x := T.offer rows loc hit
    by_cases cheap : x+T.high v≤B
    · exact (first.append (T.single_high rows s c ed different v)).mono cheap
    · change (match T.cost [t] with
        | none => false
        | some x => if x+T.high v≤B then true else
          (nonloops f.count (extension_pos (Nat.zero_lt_succ D.last) f)).all (fun g =>
            within x (T.cost [singleName D.count (record v g)]) B ||
            within 0 (T.cost [t,record v g]) B))=true at branch
      simp only [hit,cheap,if_false] at branch
      obtain ⟨g,hg,e',loc'⟩ := place_next loc (extension_pos (Nat.zero_lt_succ D.last) f) v (different v)
      let t' := record v g
      have endTest := List.all_eq_true.mp branch g hg
      rw [Bool.or_eq_true] at endTest
      rcases endTest with separate|joint
      · obtain ⟨y,h,xy⟩ := within_sound separate
        have used : t'∈[t,t'] := by simp
        change Located c e' ed [t,t'] at loc'
        obtain ⟨k,z,single⟩ := single_located (Nat.zero_lt_succ D.last) loc' used (different v)
        have second : Pays D c ed [v] y := T.offer rows single h
        exact (first.append second).mono xy
      · obtain ⟨z,h,zz⟩ := within_sound joint
        exact (T.offer rows loc' h).mono (by simpa only [zero_add] using zz)

theorem Table.pair_high {T : Table} {D : Diagram} (rows : T.Rows D) (s : T.singles D=true)
    (pairs : T.pairs D=true) {m : ℕ} (c : Fin D.count ↪ Fin m) (ed : Square → Fin m × Fin m)
    (different : ∀ u,(ed u).1≠(ed u).2) (u v : Square) : Pays D c ed [u,v] (T.pair u v) :=
  T.pair_of_test rows s c ed different u v
    (List.all_eq_true.mp (List.all_eq_true.mp pairs u (List.mem_finRange u)) v (List.mem_finRange v))

theorem Table.tail_bound {T : Table} {D : Diagram} (rows : T.Rows D) (s : T.singles D=true)
    (p : T.pairs D=true) (tails : T.tails=true) {m : ℕ} (c : Fin D.count ↪ Fin m)
    (ed : Square → Fin m × Fin m) (different : ∀ u,(ed u).1≠(ed u).2)
    {l : List Square} (sub : l.Sublist (List.finRange 8)) : Pays D c ed l (T.tail l) := by
  have each (bs : List Block) : Pays D c ed (bs.flatMap Block.slots) ((bs.map T.blockCost).sum) := by
    induction bs with
    | nil => exact pays_empty _ _
    | cons b bs ih =>
      cases b with
      | single u => exact (T.single_high rows s c ed different u).append ih
      | pair u v => exact (T.pair_high rows s p c ed different u v).append ih
  have accepted := Bool.and_eq_true_iff.mp (List.all_eq_true.mp tails l (List.mem_sublists.mpr sub))
  exact ((each (T.plan l)).perm (of_decide_eq_true accepted.1)).mono (of_decide_eq_true accepted.2)

end Levine.BookPair.PriceSearch
