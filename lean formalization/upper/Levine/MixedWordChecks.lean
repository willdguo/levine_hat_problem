import Levine.MixedSamples

/-! A single chart can be read at either of two fourth frequencies for
each old frequency. A lower bound for its loss at both frequencies can
be reused by every physical input that gives the same local word. -/

namespace Levine.Mixed

open CorePrices FiniteGame
open SevenProduct (Code State first second sampleWord nibble)

set_option maxHeartbeats 2500000
set_option maxRecDepth 16384

structure WordLoss where
  frame : ℕ
  word : ℕ
  losses : ℕ
  deriving DecidableEq, Repr

def WordLoss.gap (R : WordLoss) (u : Fin 8) : ℕ := (R.losses >>> (12*u.val))%4096

def oldLabel (s : Code) : Fin 8 := Fin.ofNat 8 s.val

private theorem common_label : ∀ i : State,oldLabel (first i)=oldLabel (second i) := by decide +kernel

def WordLoss.test {k} (R : WordLoss) (T : ScoreTable k) : Bool :=
  let X := T.data (Fin.ofNat (2^(OldProfile.coreScreen k).size) R.word)
  (List.finRange 16).all fun i =>
    decide ((R.gap (oldLabel i) : ℤ) ≤ digit X 16-digit X (nibble R.frame i.val).val)

theorem WordLoss.lower {k} (R : WordLoss) (T : ScoreTable k) (ok : R.test T=true)
    (w : Fin (2^(OldProfile.coreScreen k).size)) (hw : w.val=R.word) (i : Code) :
    (R.gap (oldLabel i) : ℤ) ≤ digit (T.data w) 16-digit (T.data w) (nibble R.frame i.val).val := by
  have eq : Fin.ofNat (2^(OldProfile.coreScreen k).size) R.word=w := by
    apply Fin.ext
    simp only [←hw,Fin.val_ofNat,Nat.mod_eq_of_lt w.isLt]
  have h := of_decide_eq_true (List.all_eq_true.mp ok i (List.mem_finRange i))
  rwa [eq] at h

def ticket (v : Layout) (sample : ℕ×ℕ) (X Y : WordLoss) : Bool :=
  let w := sampleWord v.width sample.1
  (v.leftRead==X.frame) && ((digitsRead v.P.complement v.a w).val==X.word) &&
    (v.rightRead==Y.frame) && ((digitsRead v.Q.complement v.b w).val==Y.word) &&
    (List.finRange 8).all fun i => decide (sample.2 ≤ (corePrice v.other).m.normalWeight*X.gap i+
      (corePrice 0).m.normalWeight*Y.gap i)

private theorem ticket_sound (v : Layout) (x : ℕ×ℕ) (P : ScoreTable 0) (Q : ScoreTable v.other)
    (X Y : WordLoss) (px : X.test P=true) (qy : Y.test Q=true) (ok : ticket v x X Y=true) (i : State) :
    let w := sampleWord v.width x.1
    let A := P.data (digitsRead v.P.complement v.a w)
    let B := Q.data (digitsRead v.Q.complement v.b w)
    let a : ℤ := (corePrice v.other).m.normalWeight
    let b : ℤ := (corePrice 0).m.normalWeight
    (x.2:ℤ) ≤ a*digit A 16 + b*digit B 16 - a*digit A (v.P.read (first i)).val -
      b*digit B (v.Q.read (second i)).val := by
  simp only [ticket,Bool.and_eq_true,beq_iff_eq] at ok
  obtain ⟨⟨⟨⟨f,wx⟩,g⟩,wy⟩,pay⟩ := ok
  let w := sampleWord v.width x.1
  have l := X.lower P px (digitsRead v.P.complement v.a w) wx (first i)
  have h := Y.lower Q qy (digitsRead v.Q.complement v.b w) wy (second i)
  have cost := of_decide_eq_true (List.all_eq_true.mp pay (oldLabel (first i)) (List.mem_finRange _))
  have z : (x.2:ℤ)≤((corePrice v.other).m.normalWeight:ℤ)*X.gap (oldLabel (first i))+
      ((corePrice 0).m.normalWeight:ℤ)*Y.gap (oldLabel (first i)) := by exact_mod_cast cost
  rw [←f] at l
  rw [←g,←common_label i] at h
  have l' := mul_le_mul_of_nonneg_left l (Int.natCast_nonneg (corePrice v.other).m.normalWeight)
  have h' := mul_le_mul_of_nonneg_left h (Int.natCast_nonneg (corePrice 0).m.normalWeight)
  dsimp only
  change (x.2:ℤ)≤_+_-_*digit _ (nibble v.leftRead (first i).val).val-_*digit _ (nibble v.rightRead (second i).val).val
  linarith only [z,l',h']

def ticketIndex (packed j : ℕ) : ℕ×ℕ :=
  ((packed >>> (24*j))%256,(packed >>> (24*j+8))%65536)

private instance (v : Layout) (s : Samples) : Decidable (budget v s) := by
  unfold budget
  infer_instance

private def eligible (v : Layout) (s : Samples) :=
  Function.Injective v.b ∧ (s.map Prod.fst).Nodup ∧ (∀ j : Fin s.length,s[j].1<2^v.width) ∧ budget v s

private instance (v : Layout) (s : Samples) : Decidable (eligible v s) := by unfold eligible;infer_instance

private def perWord (v : Layout) (s : Samples) (L R : ℕ → WordLoss) (packed : ℕ) (j : Fin s.length) :=
  let ids := ticketIndex packed j.val
  ticket v s[j] (L ids.1) (R ids.2)

def rowTest {k : Fin 10} (L R : ℕ → WordLoss) (row : Entry) (packed : ℕ) : Bool :=
  decide (eligible (row.1.on k) row.2) &&
    (List.finRange row.2.length).all (perWord (row.1.on k) row.2 L R packed)

private theorem assemble (v : Layout) (s : Samples) (P : ScoreTable 0) (Q : ScoreTable v.other)
    (L R : ℕ → WordLoss) (lh : ∀ n,(L n).test P=true) (rh : ∀ n,(R n).test Q=true) (packed : ℕ)
    (base : eligible v s) (all : ∀ j : Fin s.length,perWord v s L R packed j=true) : Check v P Q s := by
  obtain ⟨inj,distinct,bounds,cost⟩ := base
  refine ⟨inj,distinct,bounds,cost,fun j i => ?_⟩
  let ids := ticketIndex packed j.val
  exact ticket_sound v s[j] P Q (L ids.1) (R ids.2) (lh ids.1) (rh ids.2) (all j) i

theorem valid_of_tickets {k : Fin 10} (P : ScoreTable 0) (Q : ScoreTable k) (L R : ℕ → WordLoss)
    (lh : ∀ n,(L n).test P=true) (rh : ∀ n,(R n).test Q=true) (row : Entry) (packed : ℕ)
    (pass : rowTest (k:=k) L R row packed=true) : valid P Q row=true := by
  change decide (Check (row.1.on k) P Q row.2)=true
  apply decide_eq_true
  have both : decide (eligible (row.1.on k) row.2)=true ∧
      (List.finRange row.2.length).all (perWord (row.1.on k) row.2 L R packed)=true :=
    Bool.and_eq_true_iff.mp pass
  exact assemble (row.1.on k) row.2 P Q L R lh rh packed (of_decide_eq_true both.1)
    (fun j => List.all_eq_true.mp both.2 j (List.mem_finRange j))

theorem group_of_tickets {k : Fin 10} (P : ScoreTable 0) (Q : ScoreTable k) (L R : ℕ → WordLoss)
    (lh : ∀ n,(L n).test P=true) (rh : ∀ n,(R n).test Q=true) (rows : List Entry) (words : List ℕ)
    (pass : (List.finRange rows.length).all (fun j => rowTest (k:=k) L R rows[j] (words[j.val]?.getD 0))=true) :
    rows.all (valid P Q)=true := by
  apply List.all_eq_true.mpr
  intro row mem
  obtain ⟨i,hi⟩ := List.mem_iff_get.mp mem
  rw [←hi]
  exact valid_of_tickets P Q L R lh rh _ _ (List.all_eq_true.mp pass i (List.mem_finRange _))

end Levine.Mixed
