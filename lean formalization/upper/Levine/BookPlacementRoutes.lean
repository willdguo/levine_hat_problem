import Levine.BookRotationMenu
import Levine.BookSeatedOrbit
import Levine.BookPairCoverage
import Levine.BookFastSeatings

/-! The finite placement check first chooses a pair of templates. An
incompatible pair is rejected at an old endpoint. For a compatible
pair, the receipts are read in the order of all possible seatings. -/

namespace Levine.BookPair

open Anchor CutSpace GraphRelabel
open scoped Classical

def bookOrder : Books.Kind → Fin 6 := ![1,0,5,3,4,2]

inductive PlacementRoute where
  | inconsistent (one two : Endpoint)
  | compatible (fixed names start : ℕ)
  deriving DecidableEq, Repr

def oldName (data : ℕ) {n : ℕ} (j : Fin n) : Endpoint := Fin.ofNat 30 ((data >>> (5*j.val))%32)

def seatList {p q : ℕ} (F : Fin 288 → MoveFrame) (S : ℕ → SeatedReceipt)
    (axis : Fin 3) (C E : Chart) : ℕ → List (List (Option (Fin (p+1)))) → Bool
  | _,[] => true
  | n,w::ws => (S n).test (F (S n).frame) axis C E p q (Seatings.decode (q+1) w) &&
      seatList (p:=p) (q:=q) F S axis C E (n+1) ws

private theorem seatList.mem {p q} (F : Fin 288 → MoveFrame) (S : ℕ → SeatedReceipt)
    (axis : Fin 3) (C E : Chart) (ws : List (List (Option (Fin (p+1))))) (n : ℕ)
    (ok : seatList (p:=p) (q:=q) F S axis C E n ws=true) {w} (member : w∈ws) :
    ∃ t,(S t).test (F (S t).frame) axis C E p q (Seatings.decode (q+1) w)=true := by
  induction ws generalizing n with
  | nil => simp at member
  | cons u us ih =>
    obtain ⟨first,rest⟩ := Bool.and_eq_true_iff.mp ok
    rcases List.mem_cons.mp member with rfl|later
    · exact ⟨n,first⟩
    · exact ih (n+1) rest later

def routeTest (T : TemplateList) (F : Fin 288 → MoveFrame) (S : ℕ → SeatedReceipt)
    (route : Fin 3 → Fin 155 → Fin 155 → PlacementRoute) (axis : Fin 3) (i j : Fin 155) : Bool :=
  let C := T axis i
  let D := T axis j
  if C.first && decide (bookOrder C.kind ≤ bookOrder D.kind) then
    match route axis i j with
    | .inconsistent u v => mismatch axis C.chart D.chart C.last D.last u v
    | .compatible k names start =>
      if hp : k≤C.last+1 then
        decide (k≤D.last+1) && namesFirst axis C.chart D.chart C.last D.last k (oldName names) &&
          seatList (q:=D.last) F S axis C.chart D.chart start (Seatings.fastAll (C.last+1) (D.last+1) k hp)
      else false
  else true

private theorem reverse_alignment {m} (k l : Books.Kind) (c d : Change)
    (a : Sites k ↪ Fin m) (b : Sites l ↪ Fin m) (al : CorePrices.aligned (Books.core k) (Books.core l) c d a b) :
    CorePrices.aligned (Books.core l) (Books.core k) d c b a := by
  intro u v loc z
  have h := al v u loc.symm ((congrArg Prod.snd loc).symm.trans z)
  cases h₁ : c.swap (QuotientBridge.numbered v) <;> cases h₂ : d.swap (QuotientBridge.numbered u) <;>
    simp [h₁,h₂,SevenProduct.swapEnds] at h ⊢ <;>
    first | exact ⟨h.1.symm,h.2.symm⟩ | exact ⟨h.2.symm,h.1.symm⟩

/-- These checks suffice for every physical pair, including every
relative basis and every pattern of shared or fresh hats. -/
theorem placement_of_routes (M : SingleMenu) (T : TemplateList) (menu : M.Valid T)
    (F : Fin 288 → MoveFrame) (frames : ∀ n,(F n).Valid) (S : ℕ → SeatedReceipt)
    (route : Fin 3 → Fin 155 → Fin 155 → PlacementRoute)
    (checked : ∀ axis i j,routeTest T F S route axis i j=true) : PlacementCoverage := by
  have ordered (k l : Books.Kind) (order : bookOrder k≤bookOrder l) {m}
      (a : Sites k ↪ Fin m) (b : Sites l ↪ Fin m) (c d : Change)
      (al : CorePrices.aligned (Books.core k) (Books.core l) c d a b) :
      ∃ j : Fin 8371, Nonempty (Realizes (catalogue j)
        ((CorePrices.corePrice (Books.core l)).m.normalWeight*(CorePrices.corePrice (Books.core k)).m.normalWeight)
        (fun w s => ((CorePrices.corePrice (Books.core l)).m.normalWeight:ℤ)*
          (CorePrices.corePrice (Books.core k)).readScore (SevenProduct.Gauge.ofChange c) a w s)
        (fun w s => ((CorePrices.corePrice (Books.core k)).m.normalWeight:ℤ)*
          (CorePrices.corePrice (Books.core l)).readScore (SevenProduct.Gauge.ofChange d) b w s)) := by
    obtain ⟨axis,i,j,ki,lj,first,L,R,e,f,level,old,⟨P⟩,⟨Q⟩⟩ := M.presents T menu k l c d a b al
    have shared := shared_vertices c d a b al e f L R axis level old P Q
    have ok := checked axis i j
    simp only [routeTest,ki,lj,first,order,decide_true,Bool.and_true,if_true] at ok
    cases h : route axis i j with
    | inconsistent u v =>
      rw [h] at ok
      exact (excludes_mismatch shared u v ok).elim
    | compatible fixed names start =>
      by_cases hp : fixed≤(T axis i).last+1
      · simp only [h,dif_pos hp] at ok
        obtain ⟨initial,raw⟩ := Bool.and_eq_true_iff.mp ok
        obtain ⟨hq,labels⟩ := Bool.and_eq_true_iff.mp initial
        obtain ⟨w,hw,g,A,B⟩ := seat_shared hp (of_decide_eq_true hq) shared (oldName names) labels
        obtain ⟨row,good⟩ := seatList.mem F S _ _ _ _ start raw (Seatings.retained hw)
        exact ⟨(S row).diagram,(S row).realizes _ (frames _) c d a b al e f L R axis level old P Q _ g A B good⟩
      · simp [h,hp] at ok
  intro k l m _ a b c d al
  rcases le_total (bookOrder k) (bookOrder l) with o|o
  · exact ordered k l o a b c d al
  · obtain ⟨j,⟨receipt⟩⟩ := ordered l k o b a d c (reverse_alignment _ _ _ _ _ _ al)
    exact ⟨j,⟨by simpa only [Nat.mul_comm (CorePrices.corePrice (Books.core k)).m.normalWeight] using
      receipt.swap⟩⟩

end Levine.BookPair
