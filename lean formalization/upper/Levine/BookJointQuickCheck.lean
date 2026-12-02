import Levine.BookPlacementRoutes

/-! In each book, all seven pages share two hubs. A comparison of two seated
books can read each hub once, then compare the two leaf names and the weight
of each page. A set of occupied hat indices checks that vertex names do not
repeat. -/

namespace Levine.BookPair.QuickSeating

def unused (seen : ℕ) : List ℕ → Bool
  | [] => true
  | x::xs => !seen.testBit x && unused (seen ||| 2^x) xs

private theorem unused_facts {xs : List ℕ} {seen : ℕ} (ok : unused seen xs=true) :
    xs.Nodup ∧ ∀ y∈xs,seen.testBit y=false := by
  induction xs generalizing seen with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hx,rest⟩ := Bool.and_eq_true_iff.mp ok
    obtain ⟨nd,clear⟩ := ih rest
    have lower (y) (hy : y∈xs) : seen.testBit y=false ∧ (2^x).testBit y=false := by
      have h := clear y hy
      rwa [Nat.testBit_or,Bool.or_eq_false_iff] at h
    refine ⟨List.nodup_cons.mpr ⟨fun mem => ?_,nd⟩,fun y mem => ?_⟩
    · have h := (lower x mem).2
      simp at h
    · rcases List.mem_cons.mp mem with rfl | inside
      · simpa using hx
      · exact (lower _ inside).1

def labels (n bound : ℕ) (name : ℕ → ℕ) : Bool :=
  let xs := (List.range n).map name
  xs.all (fun x => decide (x<bound)) && unused 0 xs

private theorem labels_ok {n bound : ℕ} {name : ℕ → ℕ} (h : labels n bound name=true) :
    (∀ i : Fin n,name i.val<bound) ∧ Function.Injective (fun i : Fin n => name i.val) := by
  obtain ⟨small,nd⟩ := Bool.and_eq_true_iff.mp h
  have eq : List.ofFn (fun i : Fin n => name i.val)=(List.range n).map name := by
    rw [List.ofFn_eq_map,← List.map_coe_finRange n,List.map_map]; rfl
  exact ⟨fun i => of_decide_eq_true (List.all_eq_true.mp small _
    (List.mem_map_of_mem (List.mem_range.mpr i.isLt))),List.nodup_ofFn.mp (eq.symm ▸ (unused_facts nd).1)⟩

def pages (A C : Chart) (s p : ℕ) (name : Fin (s+1) → ℕ) (loc : Fin (p+1) → ℕ) (r : RotationCode) : Bool :=
  (name (A.hat s 0)==loc (C.hat p 0)) && (name (A.hat s 1)==loc (C.hat p 1)) &&
    (List.finRange 7).all fun t =>
      let j := r.pair t
      (A.weight t==C.weight j) && (name (A.hat s (2*(t.val+1)))==loc (C.hat p (2*(j.val+1)))) &&
        (name (A.hat s (2*(t.val+1)+1))==loc (C.hat p (2*(j.val+1)+1)))

theorem pages_ok {A C s p name loc r} (ok : pages A C s p name loc r=true) : chartOn A C s p name loc r=true := by
  obtain ⟨first,each⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨zero,one⟩ := Bool.and_eq_true_iff.mp first
  apply List.all_eq_true.mpr
  intro t ht
  obtain ⟨left,odd⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp each t ht)
  obtain ⟨weight,even⟩ := Bool.and_eq_true_iff.mp left
  refine Bool.and_eq_true_iff.mpr ⟨weight,List.all_eq_true.mpr ?_⟩
  intro b _
  apply beq_iff_eq.mpr
  cases b with
  | false => exact Prod.ext (beq_iff_eq.mp one) (beq_iff_eq.mp even)
  | true => exact Prod.ext (beq_iff_eq.mp zero) (beq_iff_eq.mp odd)

def receipt (D : Diagram) (S : SeatedReceipt) (F : MoveFrame) (axis : Fin 3) (C E : Chart) (p q : ℕ)
    (r : Seatings.Matching (p+1) (q+1)) : Bool :=
  (D.axis==axis) && (F.axis==axis) && labels D.count (p+1+(Seatings.newList r).length) S.name &&
    pages D.left C D.last p (S.name ∘ Fin.val) Fin.val F.left &&
    pages D.right E D.last q (S.name ∘ Fin.val) (Seatings.rightNumber r) F.right

theorem receipt_ok {S F axis C E p q r} (ok : receipt (catalogue S.diagram) S F axis C E p q r=true) :
    S.test F axis C E p q r=true := by
  simp only [receipt,Bool.and_eq_true] at ok
  obtain ⟨⟨⟨⟨da,fa⟩,names⟩,left⟩,right⟩ := ok
  obtain ⟨lt,inj⟩ := labels_ok names
  simp only [SeatedReceipt.test,Bool.and_eq_true,decide_eq_true_eq]
  exact ⟨⟨⟨⟨⟨da,fa⟩,lt⟩,inj⟩,pages_ok left⟩,pages_ok right⟩

def seats {p q : ℕ} (D : Fin 8371 → Diagram) (F : Fin 288 → MoveFrame) (S : ℕ → SeatedReceipt)
    (axis : Fin 3) (C E : Chart) : ℕ → List (List (Option (Fin (p+1)))) → Bool
  | _,[] => true
  | start,w::ws => let s := S start
    receipt (D s.diagram) s (F s.frame) axis C E p q (Seatings.decode (q+1) w) &&
      seats (p:=p) (q:=q) D F S axis C E (start+1) ws

theorem seats_ok {p q D F S axis C E} (catalog : ∀ t,D t=catalogue t) (n : ℕ)
    (ws : List (List (Option (Fin (p+1))))) (ok : seats (q:=q) D F S axis C E n ws=true) :
    seatList (q:=q) F S axis C E n ws=true := by
  induction ws generalizing n with
  | nil => rfl
  | cons w ws ih =>
    obtain ⟨first,rest⟩ := Bool.and_eq_true_iff.mp ok
    change receipt (D (S n).diagram) _ _ _ _ _ _ _ _=true at first
    rw [catalog] at first
    exact Bool.and_eq_true_iff.mpr ⟨receipt_ok first,ih (n+1) rest⟩

def run (D : Fin 8371 → Diagram) (T : TemplateList) (F : Fin 288 → MoveFrame) (S : ℕ → SeatedReceipt)
    (route : Fin 3 → Fin 155 → Fin 155 → PlacementRoute) (axis : Fin 3) (i j : Fin 155) : Bool :=
  let C := T axis i
  let E := T axis j
  if C.first && decide (bookOrder C.kind≤bookOrder E.kind) then
    match route axis i j with
    | .inconsistent u v => mismatch axis C.chart E.chart C.last E.last u v
    | .compatible k names start =>
      if hp : k≤C.last+1 then
        decide (k≤E.last+1) && namesFirst axis C.chart E.chart C.last E.last k (oldName names) &&
          seats (q:=E.last) D F S axis C.chart E.chart start (Seatings.fastAll (C.last+1) (E.last+1) k hp)
      else false
  else true

theorem run_ok {D T F S route axis i j} (catalog : ∀ t,D t=catalogue t)
    (ok : run D T F S route axis i j=true) : routeTest T F S route axis i j=true := by
  unfold run at ok
  unfold routeTest
  dsimp only at ok ⊢
  by_cases good : ((T axis i).first && decide (bookOrder (T axis i).kind≤bookOrder (T axis j).kind))=true
  · simp only [if_pos good] at ok ⊢
    cases eq : route axis i j with
    | inconsistent u v => simpa only [eq] using ok
    | compatible k names start =>
      simp only [eq] at ok
      by_cases small : k≤(T axis i).last+1
      · simp only [dif_pos small] at ok ⊢
        obtain ⟨first,rest⟩ := Bool.and_eq_true_iff.mp ok
        exact Bool.and_eq_true_iff.mpr ⟨first,seats_ok catalog _ _ rest⟩
      · simp [small] at ok
  · simp only [if_neg good]

end Levine.BookPair.QuickSeating
