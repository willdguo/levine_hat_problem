import Levine.BookJoint.Quick

/-! Consecutive seatings can be checked separately. Joining two intervals
preserves both the order of the matchings and the index of each receipt. -/
namespace Levine.BookPair.QuickSeating

theorem seats_append {p q} (D : Fin 8371 → Diagram) (F : Fin 288 → MoveFrame)
    (S : ℕ → SeatedReceipt) (axis : Fin 3) (C E : Chart) (start : ℕ)
    (xs ys : List (List (Option (Fin (p+1))))) :
    seats (q:=q) D F S axis C E start (xs++ys)=
      (seats (q:=q) D F S axis C E start xs && seats (q:=q) D F S axis C E (start+xs.length) ys) := by
  induction xs generalizing start with
  | nil => simp [seats]
  | cons x xs ih =>
    simp only [List.cons_append,seats,ih,List.length_cons,Bool.and_assoc]
    rw [show start+1+xs.length=start+(xs.length+1) by omega]

def segment {p q : ℕ} (D : Fin 8371 → Diagram) (F : Fin 288 → MoveFrame)
    (S : ℕ → SeatedReceipt) (axis : Fin 3) (C E : Chart) (first : ℕ)
    (xs : List (List (Option (Fin (p+1))))) (start len : ℕ) : Bool :=
  let slice := (xs.drop start).take len
  (slice.length==len) && seats (q:=q) D F S axis C E (first+start) slice

theorem segment_join {p q D F S axis C E first}
    {xs : List (List (Option (Fin (p+1))))} {start n m}
    (l : segment (q:=q) D F S axis C E first xs start n=true)
    (r : segment (q:=q) D F S axis C E first xs (start+n) m=true) :
    segment (q:=q) D F S axis C E first xs start (n+m)=true := by
  obtain ⟨lengthA,left⟩ := Bool.and_eq_true_iff.mp l
  obtain ⟨lengthB,right⟩ := Bool.and_eq_true_iff.mp r
  have a : ((xs.drop start).take n).length=n := beq_iff_eq.mp lengthA
  have b : ((xs.drop (start+n)).take m).length=m := beq_iff_eq.mp lengthB
  change (_ && _)=true
  rw [List.take_add,List.drop_drop,List.length_append,a,b,seats_append,a,Nat.add_assoc]
  exact Bool.and_eq_true_iff.mpr ⟨by simp,Bool.and_eq_true_iff.mpr ⟨left,right⟩⟩

theorem all_of_segment {p q D F S axis C E first} {xs : List (List (Option (Fin (p+1))))} {n}
    (size : xs.length=n) (checked : segment (q:=q) D F S axis C E first xs 0 n=true) :
    seats (q:=q) D F S axis C E first xs=true := by
  obtain ⟨_,s⟩ := Bool.and_eq_true_iff.mp checked
  simpa only [Nat.add_zero,List.drop_zero,←size,List.take_length] using s

end Levine.BookPair.QuickSeating

namespace Levine.BookPair.Joint
private abbrev chart (a : Fin 3) (i : Fin 155) := Singles.template a i

def interval (a : Fin 3) (i j : Fin 155) (k first : ℕ) (h : k≤(chart a i).last+1) (start len : ℕ) : Bool :=
  QuickSeating.segment (q:=(chart a j).last) FastCatalogue.diagram frame receipt a (chart a i).chart (chart a j).chart first
    (Seatings.fastAll ((chart a i).last+1) ((chart a j).last+1) k h) start len

theorem interval_join {a i j k first h start n m}
    (left : interval a i j k first h start n=true) (right : interval a i j k first h (start+n) m=true) :
    interval a i j k first h start (n+m)=true := QuickSeating.segment_join left right

theorem quick_of_interval {a i j k names first n}
    (h : k≤(chart a i).last+1)
    (good : ((chart a i).first && decide (bookOrder (chart a i).kind≤bookOrder (chart a j).kind))=true)
    (route_eq : route a i j=.compatible k names first)
    (fixed : (decide (k≤(chart a j).last+1) && namesFirst a (chart a i).chart (chart a j).chart
      (chart a i).last (chart a j).last k (oldName names))=true)
    (size : (Seatings.fastAll ((chart a i).last+1) ((chart a j).last+1) k h).length=n)
    (checked : interval a i j k first h 0 n=true) : quick a i j=true := by
  unfold quick QuickSeating.run
  dsimp only
  change (if (chart a i).first && decide (bookOrder (chart a i).kind≤bookOrder (chart a j).kind) then _ else _) = _
  rw [good,if_pos rfl,route_eq]
  dsimp only
  rw [dif_pos h,fixed,Bool.true_and]
  exact QuickSeating.all_of_segment size checked

end Levine.BookPair.Joint
