import Levine.Quotient.CensusPackedOffsets

/-! Each generator copies or shifts a fixed set of bit columns. One mask
operation performs the same copy in all sixteen packed eleven-bit entries. -/

namespace Levine.SpaceCensus.PackedActions

open SpaceCensus

structure ShiftMask where
  mask : ℕ
  distance : ℕ
  left : Bool

def ShiftMask.run (s : ShiftMask) (x : ℕ) :=
  if s.left then (x &&& s.mask) <<< s.distance else (x &&& s.mask) >>> s.distance

def ShiftMask.origin (s : ShiftMask) (k : ℕ) : Option ℕ :=
  if s.left then
    if k ≥ s.distance ∧ s.mask.testBit (k-s.distance) then some (k-s.distance) else none
  else if s.mask.testBit (s.distance+k) then some (s.distance+k) else none

theorem ShiftMask.bit (s : ShiftMask) (x k : ℕ) :
    (s.run x).testBit k = ((s.origin k).map (fun i => x.testBit i)).getD false := by
  cases hd : s.left
  · cases hm : s.mask.testBit (s.distance+k) <;> simp [ShiftMask.run,ShiftMask.origin,hd,hm]
  · by_cases hl : k ≥ s.distance <;> cases hm : s.mask.testBit (k-s.distance) <;>
      simp [ShiftMask.run,ShiftMask.origin,hd,hl,hm]

def instructions (g : Generator) : List ShiftMask := match g.val with
  | 0 => [⟨0x44889112224448891122244488911222444889112224,1,false⟩,
    ⟨0x99332664cc999332664cc999332664cc999332664cc9,0,true⟩,
    ⟨0x22444889112224448891122244488911222444889112,1,true⟩]
  | 1 => [⟨0x300600c0180300600c0180300600c0180300600c0180,2,false⟩,
    ⟨0x400801002004008010020040080100200400801002,1,false⟩,
    ⟨0xc398730e61cc398730e61cc398730e61cc398730e61c,0,true⟩,
    ⟨0x200400801002004008010020040080100200400801,1,true⟩,
    ⟨0xc0180300600c0180300600c0180300600c018030060,2,true⟩]
  | 2 => [⟨0xe01c0380700e01c0380700e01c0380700e01c038070,3,false⟩,
    ⟨0xf03e07c0f81f03e07c0f81f03e07c0f81f03e07c0f81,0,true⟩,
    ⟨0x1c0380700e01c0380700e01c0380700e01c0380700e,3,true⟩]
  | _ => [⟨0x89112224448891122244488911222444889112224448,1,false⟩,
    ⟨0x32664cc999332664cc999332664cc999332664cc9993,0,true⟩,
    ⟨0x44889112224448891122244488911222444889112224,1,true⟩,
    ⟨0x200400801002004008010020040080100200400801,2,true⟩,
    ⟨0x200400801002004008010020040080100200400801,3,true⟩,
    ⟨0x200400801002004008010020040080100200400801,5,true⟩,
    ⟨0x200400801002004008010020040080100200400801,6,true⟩,
    ⟨0x200400801002004008010020040080100200400801,9,true⟩,
    ⟨0x200400801002004008010020040080100200400801,10,true⟩]

def regular (s : ShiftMask) : Bool := (List.range 11).all fun k =>
  ((s.origin k).getD 0 < 11) && (List.range 16).all fun j =>
    s.origin (11*j+k) == (s.origin k).map (fun t => 11*j+t)

set_option maxRecDepth 16384 in
private theorem regular_all : ∀ g : Generator, (instructions g).all regular=true := by decide

theorem digit_bit (x : ℕ) (j : ℕ) (k : Fin 11) : (digit x j).val.testBit k.val=x.testBit (11*j+k.val) := by
  change ((x >>> (11*j)) % 2^11).testBit k.val = _
  rw [Nat.testBit_mod_two_pow,decide_eq_true k.isLt,Bool.true_and,Nat.testBit_shiftRight]

private theorem region (s : ShiftMask) (h : regular s=true) (x : ℕ) (j : Fin 16) (k : Fin 11) :
    (s.run x).testBit (11*j.val+k.val)=(s.run (digit x j.val).val).testBit k.val := by
  obtain ⟨hn,ha⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp h k.val (List.mem_range.mpr k.isLt))
  have le : (s.origin k.val).getD 0 < 11 := of_decide_eq_true hn
  have addr := beq_iff_eq.mp (List.all_eq_true.mp ha j.val (List.mem_range.mpr j.isLt))
  rw [ShiftMask.bit,ShiftMask.bit,addr]
  cases hs : s.origin k.val with
  | none => rfl
  | some t =>
    have ht : t < 11 := by simpa only [hs,Option.getD_some] using le
    exact (digit_bit x j.val ⟨t,ht⟩).symm

def run : List ShiftMask → ℕ → ℕ
  | [],_ => 0
  | s::ss,x => s.run x ^^^ run ss x

private theorem run_region (ss : List ShiftMask) (h : ss.all regular=true) (x : ℕ) (j : Fin 16) (k : Fin 11) :
    (run ss x).testBit (11*j.val+k.val)=(run ss (digit x j.val).val).testBit k.val := by
  induction ss with
  | nil => simp [run]
  | cons s ss ih =>
    obtain ⟨hs,ht⟩ := Bool.and_eq_true_iff.mp h
    simp only [run,Nat.testBit_xor,region s hs x j k,ih ht]

private theorem code_ext {a b : Code} (h : ∀ k : Fin 11, a.val.testBit k.val=b.val.testBit k.val) : a=b := by
  apply wordEquiv.injective
  change vector a=vector b
  funext k
  simp only [vector,QuotientRankOne.unpack,h k]

def wide (g : Generator) (x : ℕ) := run (instructions g) x

private theorem run_xor (ss : List ShiftMask) (a b : ℕ) : run ss (a ^^^ b) = run ss a ^^^ run ss b := by
  induction ss with
  | nil => simp [run]
  | cons s ss ih =>
    have hs : s.run (a ^^^ b)=s.run a ^^^ s.run b := by
      apply Nat.eq_of_testBit_eq
      intro k
      simp only [ShiftMask.bit,Nat.testBit_xor]
      cases h : s.origin k <;> simp
    simp only [run,hs,ih]
    apply Nat.eq_of_testBit_eq
    intro k
    simp only [Nat.testBit_xor]
    cases (s.run a).testBit k <;> cases (s.run b).testBit k <;>
      cases (run ss a).testBit k <;> cases (run ss b).testBit k <;> rfl

private theorem zero_case : ∀ g : Generator, digit (wide g 0) 0=(generatorMap g).apply 0 := by decide

private theorem unit_case : ∀ g : Generator, ∀ j : Fin 11,
    digit (wide g (Packed.unit j).val) 0=(generatorMap g).apply (Packed.unit j) := by decide

private theorem single (g : Generator) (w : Code) : digit (wide g w.val) 0=(generatorMap g).apply w := by
  let f (x : Code) := digit (wide g x.val) 0
  let a := generatorMap g
  have hf (x y : Code) : f (wordXor x y) = wordXor (f x) (f y) := by
    apply code_ext
    intro k
    simp only [f,wide,wordXor,run_xor,Nat.testBit_xor,digit_bit]
  have ha (x y : Code) : a.apply (wordXor x y)=wordXor (a.apply x) (a.apply y) := by
    simp only [a,realized (generator_ok g),symWord_xor]
  have eq (n : ℕ) : f (Packed.maskAux w n)=a.apply (Packed.maskAux w n) := by
    induction n with
    | zero => exact zero_case g
    | succ n ih =>
      by_cases h : n < 11
      · cases he : w.val.testBit n <;> simp [Packed.maskAux,h,he,hf,ha,ih,show f (Packed.unit ⟨n,h⟩) = a.apply (Packed.unit ⟨n,h⟩) from unit_case g _]
      · simpa [Packed.maskAux,h] using ih
  simpa only [Packed.mask_full] using eq 11

theorem wide_spec (g : Generator) (x : ℕ) (j : Fin 16) : digit (wide g x) j.val=(generatorMap g).apply (digit x j.val) := by
  rw [← single]
  apply code_ext
  intro k
  simp only [digit_bit,Nat.mul_zero,Nat.zero_add,wide]
  exact run_region _ (regular_all g) x j k

def wideLink (m p : Map) (g : Generator) :=
  (m.lo == wide g p.lo) && (m.mid == wide g p.mid) && (m.hi == wide g p.hi)

theorem wide_link {m p : Map} {g : Generator} (h : wideLink m p g=true) : link m p g=true := by
  obtain ⟨hl,h2⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨h0,h1⟩ := Bool.and_eq_true_iff.mp hl
  apply Bool.and_eq_true_iff.mpr
  refine ⟨Bool.and_eq_true_iff.mpr ⟨List.all_eq_true.mpr ?_,List.all_eq_true.mpr ?_⟩,List.all_eq_true.mpr ?_⟩
  · intro j hj; apply beq_iff_eq.mpr; rw [beq_iff_eq.mp h0]; exact wide_spec _ _ ⟨j,List.mem_range.mp hj⟩
  · intro j hj; apply beq_iff_eq.mpr; rw [beq_iff_eq.mp h1]; exact wide_spec _ _ ⟨j,List.mem_range.mp hj⟩
  · intro j hj; apply beq_iff_eq.mpr; rw [beq_iff_eq.mp h2]; exact wide_spec _ _ ⟨j,(List.mem_range.mp hj).trans_le (by decide)⟩

def wideChecked (maps : ℕ → Map) (edges : ℕ → ℕ) (i : ℕ) :=
  if i=0 then true else let e := edges i; decide (parent e < i) && wideLink (maps i) (maps (parent e)) (turn e)

theorem wide_sound {maps : ℕ → Map} {edges : ℕ → ℕ} {i : ℕ} (h : wideChecked maps edges i=true) : checked maps edges i=true := by
  by_cases hz : i=0
  · simp [checked,hz]
  · obtain ⟨hl,hm⟩ := Bool.and_eq_true_iff.mp (by simpa only [wideChecked,hz,if_false] using h)
    simp only [checked,hz,if_false]
    exact Bool.and_eq_true_iff.mpr ⟨hl,wide_link hm⟩

end Levine.SpaceCensus.PackedActions
