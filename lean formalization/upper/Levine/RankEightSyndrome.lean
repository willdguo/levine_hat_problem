import Levine.RankEightFourier
import Mathlib.Data.Nat.Bitwise

/-! The two injections in the rank-eight argument follow from ordinary
linear algebra. Formal generators distinguish annihilating characters
when they extend the cut space to the ambient cube. Exterior bits
distinguish them when every assignment on the core can occur. -/

namespace Levine.RankEight.Packing

open Anchor Quotient GraphicMinor Finset Fourier
open scoped BigOperators Classical

def gen : Shape → List ℕ
  | .tetrahedron => [2729,3274,244,3844]
  | .doubled => [817,122,1922]

def vgen (s : Shape) (m : ℕ) := Codes.vector (Codes.fromNat (width s + 9) m)
def formal (s : Shape) := Submodule.span Bit { q | ∃ m∈gen s, q=vgen s m }

private theorem small (s : Shape) : width s + 9≤15 := by cases s <;> decide

private theorem pair_zero (w : ℕ) : pairBit 0 w = 0 := by
  simp [pairBit,pop15]

private def parity {d : ℕ} (m : ℕ) : Module.Dual Bit (Cube d) where
  toFun x := ((pairBit (encode x) m : ℕ):Bit)
  map_add' x y := by rw [encode_add,pairBit_add,ZMod.natCast_mod,Nat.cast_add]
  map_smul' k x := by
    rcases bit_cases k with rfl|rfl <;> simp [encode,pair_zero]

private theorem parity_coord {d : ℕ} (hd : d≤15) (m : ℕ) (i : Fin d) :
    parity m (coordinate i)=Codes.vector (Codes.fromNat d m) i := by
  have enc : encode (coordinate i)=2^i.val := by
    simpa only [←word_val] using congrArg Fin.val (Codes.word_coordinate i)
  have one : pop15 (2^i.val)=1 := (by decide : ∀ j : Fin 15,pop15 (2^j.val)=1) ⟨i.val,lt_of_lt_of_le i.isLt hd⟩
  change ((pairBit (encode (coordinate i)) m : ℕ) : Bit) = _
  rw [enc]
  simp only [pairBit,Nat.and_comm (2^i.val) m,Nat.and_two_pow,Codes.vector,Codes.fromNat,
    Nat.testBit_mod_two_pow,decide_eq_true i.isLt,Bool.true_and]
  cases m.testBit i.val
  · simp [pop15]
  · simp [one]

theorem pair_eval {d : ℕ} (hd : d≤15) (x : Cube d) (m : ℕ) :
    ((pairBit (encode x) m : ℕ):Bit)=pairing x (Codes.vector (Codes.fromNat d m)) := by
  calc
    _ = pairing (fun i => parity m (coordinate i)) x := (dual_ext (parity m) x).symm
    _ = _ := by simp only [parity_coord hd]; simp [pairing,dot,mul_comm]

private theorem bits3 : ∀ a b c u v w : Fin 2, a.val+2*b.val+4*c.val=u.val+2*v.val+4*w.val →
    a=u ∧ b=v ∧ c=w := by decide
private theorem bits4 : ∀ a b c d u v w z : Fin 2,
    a.val+2*b.val+4*c.val+8*d.val=u.val+2*v.val+4*w.val+8*z.val →
    a=u ∧ b=v ∧ c=w ∧ d=z := by decide

private theorem each_pair (s : Shape) {x y : ℕ} (h : syndrome s x=syndrome s y) :
    ∀ m∈gen s, pairBit x m=pairBit y m := by
  let v (z m : ℕ) : Fin 2 := ⟨pairBit z m,Nat.mod_lt _ (by decide)⟩
  cases s
  · obtain ⟨a,b,c,d⟩ := bits4 (v x 2729) (v x 3274) (v x 244) (v x 3844)
      (v y 2729) (v y 3274) (v y 244) (v y 3844) h
    intro m hm
    simp [gen] at hm
    rcases hm with rfl|rfl|rfl|rfl
    all_goals first | exact congrArg Fin.val a | exact congrArg Fin.val b | exact congrArg Fin.val c | exact congrArg Fin.val d
  · obtain ⟨a,b,c⟩ := bits3 (v x 817) (v x 122) (v x 1922) (v y 817) (v y 122) (v y 1922) h
    intro m hm
    simp [gen] at hm
    rcases hm with rfl|rfl|rfl
    all_goals first | exact congrArg Fin.val a | exact congrArg Fin.val b | exact congrArg Fin.val c

theorem syndrome_injective (s : Shape) (T : Submodule Bit (Cube (width s + 9))) (covers : T⊔formal s=⊤) :
    Function.Injective (fun z : orthogonal T => syndrome s (encode z.val)) := by
  intro a b same
  have agree (x : Cube (width s + 9)) (hx : x∈T⊔formal s) : pairing a.val x=pairing b.val x := by
    obtain ⟨u,hu,v,hv,rfl⟩ := Submodule.mem_sup.mp hx
    rw [map_add,map_add,(mem_orthogonal _ _).mp a.2 u hu,(mem_orthogonal _ _).mp b.2 u hu,zero_add,zero_add]
    refine Submodule.span_induction (p:=fun x _=>pairing a.val x=pairing b.val x) ?_ ?_ ?_ ?_ hv
    · rintro _ ⟨m,hm,rfl⟩
      rw [vgen,←pair_eval (small s),←pair_eval (small s),each_pair s same m hm]
    · simp
    · intro x y _ _ hx hy; simp only [map_add,hx,hy]
    · intro k x _ hx; simp only [map_smul,hx]
  apply Subtype.ext
  funext i
  simpa only [pairing_coordinate] using agree (coordinate i) (covers.symm ▸ Submodule.mem_top)

def CoreCovered (s : Shape) (T : Submodule Bit (Cube (width s + 9))) : Prop :=
  ∀ x : Cube (width s + 9), ∃ y∈T, ∀ i : Fin (width s + 9), i.val<width s → y i=x i

theorem exterior_injective (s : Shape) (T : Submodule Bit (Cube (width s + 9))) (cover : CoreCovered s T) :
    Function.Injective (fun z : orthogonal T => exterior s (encode z.val)) := by
  intro a b same
  have outside (i : Fin (width s + 9)) (hi : width s ≤ i.val) : a.val i=b.val i := by
    have eq := congrArg (fun u : ℕ=>u.testBit (i.val-width s)) same
    change ((encode a.val) >>> width s).testBit (i.val-width s)=((encode b.val) >>> width s).testBit (i.val-width s) at eq
    simp only [Nat.testBit_shiftRight,Nat.add_sub_of_le hi] at eq
    have sig := (QuotientBridge.encode_testBit a.val i).symm.trans (eq.trans (QuotientBridge.encode_testBit b.val i))
    exact (by decide : ∀ c d : Bit, decide (c≠0)=decide (d≠0) → c=d) _ _ sig
  have agree (x : Cube (width s + 9)) : pairing a.val x=pairing b.val x := by
    obtain ⟨y,hy,hxy⟩ := cover x
    have eq : pairing a.val x-pairing b.val x=pairing a.val y-pairing b.val y := by
      simp only [pairing,LinearMap.coe_mk,AddHom.coe_mk,dot,←sum_sub_distrib]
      apply sum_congr rfl
      intro i _
      by_cases h : i.val<width s
      · rw [hxy i h]
      · rw [outside i (by omega),sub_self,sub_self]
    rw [(mem_orthogonal _ _).mp a.2 y hy,(mem_orthogonal _ _).mp b.2 y hy,sub_self] at eq
    exact sub_eq_zero.mp eq
  exact Subtype.ext (funext fun i=>by simpa only [pairing_coordinate] using agree (coordinate i))

theorem mean_le (s : Shape) (T : Submodule Bit (Cube (width s + 9))) (covers : T⊔formal s=⊤) (core : CoreCovered s T) :
    (∑ x:T,score s (encode x.val)) ≤ 6*(Fintype.card T : ℤ) := by
  have ri := syndrome_injective s T covers
  have oi := exterior_injective s T core
  cases s
  · apply Fourier.tetrahedron (S:=T)
    · intro a b h
      apply ri
      simpa only [RankEight.Tetrahedron.syn,word_val] using congrArg Fin.val h
    · intro a b h
      apply oi
      simpa only [RankEight.Tetrahedron.extWord,word_val] using h
  · apply Fourier.doubled (S:=T) _ oi
    intro a b h
    exact ri (congrArg Fin.val h)

end Levine.RankEight.Packing
