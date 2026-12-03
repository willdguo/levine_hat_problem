import Levine.BookJoint.SeatSegments

namespace Levine.BookPair.QuickSeating

def readCoord (z i : ℕ) := (z >>> (5*(i+1)))%32

def coordinatesMatch {p : ℕ} (q z : ℕ) (w : List (Option (Fin p))) : Bool :=
  let r := Seatings.decode q w
  (z%32==p+(Seatings.newList r).length) &&
    (List.finRange q).all fun i => readCoord z i.val==Seatings.rightNumber r i

def isTable {p : ℕ} (q : ℕ) : List (List (Option (Fin p))) → ℕ → ℕ → Bool
  | [],0,_ => true
  | w::ws,n+1,z => coordinatesMatch q (z%18446744073709551616) w && isTable q ws n (z >>> 64)
  | _,_,_ => false

def fromCell (D : Diagram) (S : SeatedReceipt) (F : MoveFrame) (axis : Fin 3) (C E : Chart) (p q z : ℕ) : Bool :=
  (D.axis==axis) && (F.axis==axis) && labels D.count (z%32) S.name &&
    pages D.left C D.last p (S.name ∘ Fin.val) Fin.val F.left &&
    pages D.right E D.last q (S.name ∘ Fin.val) (fun i => readCoord z i.val) F.right

theorem fromCell_eq {D S F axis C E p q z} {w : List (Option (Fin (p+1)))}
    (h : coordinatesMatch (q+1) z w=true) :
    fromCell D S F axis C E p q z=receipt D S F axis C E p q (Seatings.decode (q+1) w) := by
  obtain ⟨n,coords⟩ := Bool.and_eq_true_iff.mp h
  have co : (fun i : Fin (q+1) => readCoord z i.val)=Seatings.rightNumber (Seatings.decode (q+1) w) :=
    funext fun i => beq_iff_eq.mp (List.all_eq_true.mp coords i (List.mem_finRange i))
  unfold fromCell receipt
  rw [beq_iff_eq.mp n,co]

def namedSeats (D : Fin 8371 → Diagram) (F : Fin 288 → MoveFrame) (S : ℕ → SeatedReceipt)
    (axis : Fin 3) (C E : Chart) (p q : ℕ) : ℕ → ℕ → ℕ → Bool
  | _,0,_ => true
  | start,n+1,z => let s := S start
    fromCell (D s.diagram) s (F s.frame) axis C E p q (z%18446744073709551616) &&
      namedSeats D F S axis C E p q (start+1) n (z >>> 64)

theorem namedSeats_eq {p q : ℕ} (D : Fin 8371 → Diagram) (F : Fin 288 → MoveFrame) (S : ℕ → SeatedReceipt)
    (axis : Fin 3) (C E : Chart) (start n z : ℕ) (ws : List (List (Option (Fin (p+1)))))
    (h : isTable (q+1) ws n z=true) :
    namedSeats D F S axis C E p q start n z=seats (p:=p) (q:=q) D F S axis C E start ws := by
  induction ws generalizing start n z with
  | nil => cases n with | zero => rfl | succ => contradiction
  | cons w ws ih =>
    cases n with
    | zero => contradiction
    | succ n =>
      obtain ⟨one,rest⟩ := Bool.and_eq_true_iff.mp h
      rw [namedSeats,seats,fromCell_eq one,ih _ _ _ rest]


theorem isTable_size {p q n z} {words : List (List (Option (Fin p)))} (h : isTable q words n z=true) :
    words.length=n := by
  induction words generalizing n z with
  | nil => cases n with | zero => rfl | succ => contradiction
  | cons w ws ih =>
    cases n with
    | zero => contradiction
    | succ n => exact congrArg Nat.succ (ih (Bool.and_eq_true_iff.mp h).2)

private theorem shifted (z a b : Nat) :
    (z >>> (64*a)) >>> (64*b)=z >>> (64*(a+b)) := by
  rw [←Nat.shiftRight_add,Nat.mul_add]

theorem isTable_append {p q} (as bs : List (List (Option (Fin p)))) {a b z}
    (first : isTable q as a z=true) (second : isTable q bs b (z >>> (64*a))=true) :
    isTable q (as++bs) (a+b) z=true := by
  induction as generalizing a z with
  | nil =>
    cases a with
    | zero => simpa using second
    | succ => contradiction
  | cons w ws ih =>
    cases a with
    | zero => contradiction
    | succ a =>
      obtain ⟨head,tail⟩ := Bool.and_eq_true_iff.mp first
      rw [List.cons_append,Nat.succ_add,isTable]
      apply Bool.and_eq_true_iff.mpr
      refine ⟨head,ih tail ?_⟩
      rwa [←Nat.shiftRight_add,show 64+64*a=64*(a+1) by omega]

def tablePiece {p} (q : Nat) (words : List (List (Option (Fin p)))) (z offset len : Nat) : Bool :=
  isTable q ((words.drop offset).take len) len (z >>> (64*offset))

theorem tablePiece_join {p q} {words : List (List (Option (Fin p)))} {z start a b}
    (left : tablePiece q words z start a=true) (right : tablePiece q words z (start+a) b=true) :
    tablePiece q words z start (a+b)=true := by
  unfold tablePiece at *
  rw [List.take_add,List.drop_drop]
  exact isTable_append _ _ left (by rwa [shifted])

theorem isTable_of_pieces {p q} {ws : List (List (Option (Fin p)))} {z n}
    (size : ws.length=n) (parts : tablePiece q ws z 0 n=true) : isTable q ws n z=true := by
  simpa only [tablePiece,List.drop_zero,←size,List.take_length,Nat.mul_zero,Nat.shiftRight_zero] using parts

theorem named_append {D F S axis C E p q} (start n m z : Nat)
    (left : namedSeats D F S axis C E p q start n z=true)
    (right : namedSeats D F S axis C E p q (start+n) m (z >>> (64*n))=true) :
    namedSeats D F S axis C E p q start (n+m) z=true := by
  induction n generalizing start z with
  | zero => simpa using right
  | succ n ih =>
    obtain ⟨one,rest⟩ := Bool.and_eq_true_iff.mp left
    rw [Nat.succ_add,namedSeats]
    refine Bool.and_eq_true_iff.mpr ⟨one,ih _ _ rest ?_⟩
    rw [←Nat.shiftRight_add,show 64+64*n=64*(n+1) by omega,show start+1+n=start+(n+1) by omega]
    exact right

end Levine.BookPair.QuickSeating

namespace Levine.BookPair.Joint
private abbrev T (a : Fin 3) (i : Fin 155) := Singles.template a i

def packedInterval (a : Fin 3) (i j : Fin 155) (first z start n : Nat) : Bool :=
  QuickSeating.namedSeats FastCatalogue.diagram frame receipt a (T a i).chart (T a j).chart
    (T a i).last (T a j).last (first+start) n (z >>> (64*start))

theorem packedInterval_join {a i j first z start n m}
    (left : packedInterval a i j first z start n=true)
    (right : packedInterval a i j first z (start+n) m=true) :
    packedInterval a i j first z start (n+m)=true := by
  apply QuickSeating.named_append _ _ _ _ left
  simpa only [packedInterval,Nat.add_assoc,←Nat.shiftRight_add,Nat.mul_add] using right

theorem quick_of_packed {a i j k names first n z}
    (h : k≤(T a i).last+1)
    (good : ((T a i).first && decide (bookOrder (T a i).kind≤bookOrder (T a j).kind))=true)
    (route_eq : route a i j=.compatible k names first)
    (fixed : (decide (k≤(T a j).last+1) && namesFirst a (T a i).chart (T a j).chart
      (T a i).last (T a j).last k (oldName names))=true)
    (table : QuickSeating.isTable ((T a j).last+1) (Seatings.fastAll ((T a i).last+1) ((T a j).last+1) k h) n z=true)
    (checked : packedInterval a i j first z 0 n=true) : quick a i j=true := by
  let ws := Seatings.fastAll ((T a i).last+1) ((T a j).last+1) k h
  have sz : ws.length=n := QuickSeating.isTable_size table
  have slice : (ws.drop 0).take n=ws := by
    rw [List.drop_zero]
    exact List.take_of_length_le (le_of_eq sz)
  apply quick_of_interval h good route_eq fixed sz
  change (((ws.drop 0).take n).length==n && QuickSeating.seats (q:=(T a j).last)
    FastCatalogue.diagram frame receipt a (T a i).chart (T a j).chart (first+0) ((ws.drop 0).take n))=true
  rw [slice]
  apply Bool.and_eq_true_iff.mpr
  refine ⟨beq_iff_eq.mpr sz,?_⟩
  have ok := QuickSeating.namedSeats_eq FastCatalogue.diagram frame receipt a (T a i).chart (T a j).chart first n z ws table
  apply ok.symm.trans
  exact checked

end Levine.BookPair.Joint
