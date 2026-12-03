import Levine.BookPairSiblingModel
import Levine.BookPairSiblingBudget

/-! A price validated with two sign classes bounds the original
thirty-two joint frequencies on the same uniform hat words. -/
namespace Levine.BookPair.Sibling
open Anchor CutSpace FiniteGame SevenProduct Finset
open PriceSearch
open scoped BigOperators
open private width_eq score_class from Levine.BookPairProjectedPhysical
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

private theorem endpoints (n : ℕ) {e : Projected.Edge} {ts : List Projected.Edge} (member : e∈ts) :
    e.2.1<Projected.width n ts ∧ e.2.2<Projected.width n ts := by
  induction ts with
  | nil => simp at member
  | cons t ts ih =>
    rw [List.mem_cons] at member
    rcases member with rfl | mem
    · simp only [Projected.width];omega
    · obtain ⟨a,b⟩ := ih mem
      simp only [Projected.width]
      omega

private def sign (s : Fin 2) : ℤ := if s=0 then 1 else -1

private def lastValue (g : Group) (h t : ℕ) (w : Fin (2^g.dim)) (s : Fin 2) :=
  cap g.caps w.val s + difference w.val g.dim h t*(96*sign s)

private theorem last_matrix (g : Group) (h t : ℕ) (ha : h<g.dim) (hb : t<g.dim)
    (small : Small g.caps g.dim) :
    Rectangular.matrix (lastValue g h t)=after g h t := by
  have packed : Packed.vector (fun s : Fin 2 => 96*sign s)=96*(1-4294967296) := by decide
  have eq := Rectangular.matrix_arrow (k:=2) (⟨h,ha⟩ : Fin g.dim) (⟨t,hb⟩ : Fin g.dim) (fun s => 96*sign s)
  rw [packed] at eq
  unfold lastValue
  rw [Rectangular.add,cap_matrix small]
  unfold after
  congr 1
  simpa only [difference,Nat.mod_eq_of_lt ha,Nat.mod_eq_of_lt hb,binaryWord] using eq

private theorem last_bound (g : Group) (small : Small g.caps g.dim) (h t : ℕ)
    (w : Fin (2^g.dim)) (s : Fin 2) : |lastValue g h t w s|≤100000000 := by
  have c := small_cap small w s
  have d := abs_le.mp (difference_abs w.val g.dim h t)
  unfold lastValue sign
  split <;> apply abs_le.mpr <;> constructor <;> linarith

private theorem with_edge (D : Diagram) (ts : List Projected.Edge) (e : Projected.Edge)
    (p x m : ℕ) (w : Fin (2^m)) (c : Fin 16) :
    score D (ts++[e]) p x m w c=score D ts p x m w c+
      96*difference w.val m e.2.1 e.2.2*Projected.phase D.axis e.1 c := by
  simp only [score,List.map_append,List.map_cons,List.map_nil,List.sum_append,List.sum_cons,List.sum_nil,add_zero]
  ring

private theorem paid (D : Diagram) (x : ℕ) (b : Projected.Bounded D x) (g : Group)
    (M : Model g D x) (ts : List Projected.Edge) (e : Projected.Edge) (c : ℤ)
    (perm : ts.Perm (g.terms++[e])) (slot : e.1=g.slot) (sz : Projected.width D.count ts=g.dim)
    (yes : fits g.dim g.price c (after g e.2.1 e.2.2)=true) :
    Supported D (ts.map numericEdge) g.price c := by
  rcases g with ⟨pre,u,p,dim,caps⟩
  change e.1=u at slot
  subst u
  change Projected.width D.count ts=dim at sz
  have size := (width_eq D ts).symm.trans sz
  clear sz
  subst dim
  let m := PriceSearch.width D (ts.map numericEdge)
  let g : Group := ⟨pre,e.1,p,m,caps⟩
  change Model g D x at M
  change fits m p c (after g e.2.1 e.2.2)=true at yes
  have last := endpoints D.count (e:=e) (ts:=ts) (perm.mem_iff.mpr (by simp))
  rw [width_eq] at last
  let orig := fun (w : Fin (2^m)) i => localScore D (ts.map numericEdge) p (binaryWord _ w) i
  have classes (w : Fin (2^m)) (i : State) : ∃ j,262144+orig w i≤lastValue g e.2.1 e.2.2 w j := by
    obtain ⟨j,hit⟩ := score_class D ts p x b w i
    change orig w i≤score D ts p x m w j at hit
    have same : score D ts p x m w j=score D (pre++[e]) p x m w j := by
      unfold score
      rw [(perm.map _).sum_eq]
    rw [same,with_edge] at hit
    have h := M.dominates w j
    refine ⟨signClass D.axis e.1 j,?_⟩
    change 262144+score D pre p x m w j≤cap caps w.val (signClass D.axis e.1 j) at h
    change 262144+orig w i≤cap caps w.val (signClass D.axis e.1 j)+
      difference w.val m e.2.1 e.2.2*(96*(if signClass D.axis e.1 j=0 then 1 else -1))
    rw [signClass_value]
    linarith
  have mass := result (m:=m) M.dimBound p c _ orig _ (last_matrix g _ _ last.1 last.2 M.capsSmall)
    (last_bound g M.capsSmall _ _) classes yes
  have eq : (∑ w : Fin (2^m),localSupport D (ts.map numericEdge) p (binaryWord m w))=
      ∑ w,localSupport D (ts.map numericEdge) p w := (uniformWords m).sum_comp _
  refine ⟨M.minPrice,?_⟩
  change (1048576:ℤ)*(5*(∑ w : Fin (2^m),localSupport D (ts.map numericEdge) p (binaryWord m w))-
    1344*(p:ℤ)*((2^m:ℕ):ℤ))≤c*((2^m:ℕ):ℤ) at mass
  rw [eq] at mass
  exact mass

theorem supported (D : Diagram) (t : NumericTicket) (x : ℕ) (b : Projected.Bounded D x)
    (g : Group) (model : Model g D x) (ok : g.accept D.count t=true) :
    Supported D (t.terms.map numericEdge) t.price t.ceiling := by
  unfold Group.accept at ok
  cases h : t.terms.getLast? with
  | none => simp [h] at ok
  | some e =>
    rw [h] at ok
    obtain ⟨entries,cost⟩ := Bool.and_eq_true_iff.mp ok
    obtain ⟨pre,slot,price,sz⟩ := of_decide_eq_true entries
    obtain ⟨es,eq⟩ := List.getLast?_eq_some_iff.mp h
    rw [eq,List.dropLast_concat] at pre
    have actual : t.terms=g.terms++[e] := by simpa only [←pre] using eq
    rw [actual] at sz ⊢
    rw [price]
    exact paid D x b g model (g.terms++[e]) e t.ceiling (List.Perm.refl _) slot sz cost

def Group.acceptAt (g : Group) (n : ℕ) (t : NumericTicket) (h k : ℕ) : Bool :=
  decide (t.terms.Perm (g.terms++[(g.slot,h,k)]) ∧ t.price=g.price ∧
    Projected.width n t.terms=g.dim) && fits g.dim g.price t.ceiling (after g h k)

theorem supported_at (D : Diagram) (t : NumericTicket) (x : ℕ) (b : Projected.Bounded D x)
    (g : Group) (model : Model g D x) (h k : ℕ) (ok : g.acceptAt D.count t h k=true) :
    Supported D (t.terms.map numericEdge) t.price t.ceiling := by
  obtain ⟨shape,fee⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨perm,same,dim⟩ := of_decide_eq_true shape
  rw [same]
  exact paid D x b g model t.terms (g.slot,h,k) t.ceiling perm rfl dim fee

end Levine.BookPair.Sibling
