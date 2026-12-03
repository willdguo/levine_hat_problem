import Levine.BookPairSiblingExtension
import Levine.BookPairPriceKey
import Levine.BookPairSiblingKeyMachine

/-! In one group of tickets, the order of the slots is fixed. Changing the last selected edge changes just two base-sixteen digits of the full ledger key. The equality of complete keys recovers every edge and its endpoints. -/
namespace Levine.BookPair.Sibling
open PriceSearch
open private unpack from Levine.BookPairNumericTicket
open private unpack_tag bounded_sound from Levine.BookPairPriceKey
open private member from Levine.BookPairSiblingRanges

theorem tag_insert (front back : List Projected.Edge) (u : Fin 8) (a b : Nat) :
    Program.tag (front++(u,a,b)::back)=Program.tag (front++(u,0,0)::back)+2048^front.length*(16*a+b) := by
  induction front with
  | nil => simp [Program.tag];omega
  | cons f fs ih =>
    simp only [List.cons_append,Program.tag,ih,List.length_cons,pow_succ]
    ring

theorem width_insert (n : Nat) (front back : List Projected.Edge) (u : Fin 8) (a b : Nat) :
    Projected.width n (front++(u,a,b)::back)=max (Projected.width n (front++back)) (max (a+1) (b+1)) := by
  induction front with
  | nil => simp [Projected.width,max_comm]
  | cons f fs ih => simp only [List.cons_append,Projected.width,ih,max_assoc]

theorem KeyShape.paid (s : KeyShape) (g : Group) (D : Diagram) (L : PriceLedger) (x : Nat)
    (model : Projected.Bounded D x) (M : Model g D x) (size : Projected.width D.count g.terms≤g.dim)
    (shape : s.valid g D.count=true) (idx h k : Nat) (pass : s.accept g L idx h k=true) :
    let t := L.numericTicket idx
    Supported D (t.terms.map numericEdge) t.price t.ceiling := by
  obtain ⟨small,facts⟩ := Bool.and_eq_true_iff.mp shape
  obtain ⟨perm,width,code,stride⟩ := of_decide_eq_true facts
  obtain ⟨len,ends⟩ := bounded_sound _ _ small
  obtain ⟨pass1,fee⟩ := Bool.and_eq_true_iff.mp pass
  obtain ⟨pass2,price⟩ := Bool.and_eq_true_iff.mp pass1
  obtain ⟨limits,key⟩ := Bool.and_eq_true_iff.mp pass2
  obtain ⟨isJoint,dimLim⟩ := of_decide_eq_true limits
  let dim := max g.dim (max (h+1) (k+1))
  have le : g.dim≤dim := le_max_left .. 
  have liftDim : (g.lift (dim-g.dim)).dim=dim := by change g.dim+(dim-g.dim)=dim;omega
  let e : Projected.Edge := (g.slot,h,k)
  let seq := s.front++e::s.back
  have fullKey : (L.numericCell idx >>> 35)=Program.tag seq := by
    rw [beq_iff_eq.mp key,code,stride]
    exact (tag_insert ..).symm
  have terms : (L.numericTicket idx).terms=seq := by
    simp only [PriceLedger.numericTicket,if_neg (Nat.not_lt.mpr isJoint),fullKey]
    apply unpack_tag
    · change (s.front++e::s.back).length≤8
      simp only [List.length_append,List.length_cons] at len ⊢
      omega
    · intro t inc
      rcases List.mem_append.mp inc with a|b
      · exact ends _ (List.mem_append.mpr (Or.inl a))
      · rcases List.mem_cons.mp b with rfl|inside
        · change h<16 ∧ k<16
          change max g.dim (max (h+1) (k+1))≤16 at dimLim
          omega
        · exact ends _ (List.mem_append.mpr (Or.inr inside))
  have shuffle : seq.Perm (g.terms++[e]) := by
    have moved : (e::s.back).Perm (s.back++[e]) := List.perm_append_comm (l₁:=[e]) (l₂:=s.back)
    exact (moved.append_left s.front).trans (by simpa only [List.append_assoc] using perm.append_right [e])
  have sameWidth : Projected.width D.count seq=dim := (width_insert ..).trans (by rw [width])
  apply supported_at D (L.numericTicket idx) x model (g.lift (dim-g.dim)) (model_lift M size _ (by omega)) h k
  apply Bool.and_eq_true_iff.mpr
  constructor
  · apply decide_eq_true
    refine ⟨?_,?_,?_⟩
    · rw [terms];exact shuffle
    · exact beq_iff_eq.mp price
    · rw [terms,sameWidth,liftDim]
  · rw [liftDim]
    exact fee

theorem from_shape (D : Diagram) (L : PriceLedger) (x n : Nat) (a : Fin 3) (base : Int)
    (hn : D.count=n) (ha : D.axis=a) (hb : base=Projected.baseline n x) (model : Projected.Bounded D x)
    (g : Group) (s : KeyShape) (lo : Nat) (rows : List Nat) (valid : g.valid n a base=true)
    (shape : s.valid g n=true)
    (tests : rows.all (fun z => s.accept g L ((lo+z/256)%L.ticketCount) ((z/16)%16) (z%16))=true) :
    Covers D L lo (marks (rows.map (·/256))) := by
  subst n a base
  obtain ⟨numbers,_⟩ := Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp valid).1
  have sz := (of_decide_eq_true numbers).2.2.2.1
  have M := model_of_valid g D x model valid
  intro i yes
  obtain ⟨z,inc,rfl⟩ := List.mem_map.mp (member yes)
  exact s.paid g D L x model M sz shape _ _ _ (List.all_eq_true.mp tests z inc)

private theorem marks_eq (ids : List Nat) : keyMarks ids=marks ids := by
  induction ids with
  | nil => rfl
  | cons i xs ih => simp only [keyMarks,marks,ih]

/-- Reading any index certified by the finite ledger proof gives a
support bound on the corresponding physical hat words. -/
theorem cover_sound (D : Diagram) (L : PriceLedger) (x n : Nat) (a : Fin 3) (base : Int)
    (hn : D.count=n) (ha : D.axis=a) (hb : base=Projected.baseline n x) (model : Projected.Bounded D x)
    {lo bits : Nat} (paid : LedgerCover L n a base lo bits) : Covers D L lo bits := by
  induction paid with
  | group g s rows valid shape tests =>
    rw [marks_eq]
    exact from_shape D L x n a base hn ha hb model g s lo rows valid shape tests
  | direct ids tests =>
    rw [marks_eq]
    exact from_direct D L x n a base hn ha hb model lo ids tests
  | unite ca cb ha hb => exact unite ha hb

end Levine.BookPair.Sibling
