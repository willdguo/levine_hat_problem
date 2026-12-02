import Levine.MixedLayout
import Levine.CoreScoreTable
import Levine.SevenProductSamples

namespace Levine.Mixed

open Anchor CutSpace FiniteGame Terminal GraphRelabel OldProfile CorePrices Finset
open SevenProduct (Code State Gauge first second inputCount sampleWord)
open scoped BigOperators

abbrev Samples := List (ℕ × ℕ)

/-- Integer budget after clearing the two dual denominators. -/
def budget (v : Layout) (s : Samples) : Prop :=
  let p := corePrice 0
  let q := corePrice v.other
  let W := q.m.normalWeight*p.m.normalWeight
  let N := inputCount v.width
  5*(p.num*q.den+q.num*p.den)*W*N ≤
    32*p.den*q.den*W*N+5*p.den*q.den*(∑ j : Fin s.length,s[j].2)

def Check (v : Layout) (p : ScoreTable 0) (q : ScoreTable v.other) (s : Samples) : Prop :=
  Function.Injective v.b ∧ (s.map Prod.fst).Nodup ∧ (∀ j : Fin s.length,s[j].1<2^v.width) ∧
  budget v s ∧ ∀ (j : Fin s.length) (i : State),
    let w := sampleWord v.width s[j].1
    let X := p.data (digitsRead v.P.complement v.a w)
    let Y := q.data (digitsRead v.Q.complement v.b w)
    let a : ℤ := (corePrice v.other).m.normalWeight
    let b : ℤ := (corePrice 0).m.normalWeight
    (s[j].2:ℤ) ≤ a*digit X 16 + b*digit Y 16 -
      a*digit X (v.P.read (first i)).val - b*digit Y (v.Q.read (second i)).val

instance (v : Layout) (p : ScoreTable 0) (q : ScoreTable v.other) (s : Samples) :
    Decidable (Check v p q s) := by unfold Check budget; infer_instance

private theorem samples_injective (v : Layout) (s : Samples) (nd : (s.map Prod.fst).Nodup)
    (lt : ∀ j : Fin s.length,s[j].1<2^v.width) :
    Function.Injective (fun j : Fin s.length => sampleWord v.width s[j].1) := by
  intro i j h
  let t (j : Fin s.length) : Fin (2^v.width) := ⟨s[j].1,lt j⟩
  have eq : t i=t j := (GraphPrice.visible v.width).symm.injective h
  let ix (j : Fin s.length) : Fin (s.map Prod.fst).length := ⟨j.val,by simp⟩
  have val (j : Fin s.length) : (s.map Prod.fst).get (ix j)=(t j).val := by simp [ix,t]
  have same := (nd.get_inj_iff (i:=ix i) (j:=ix j)).mp ((val i).trans ((congrArg Fin.val eq).trans (val j).symm))
  exact Fin.ext (congrArg (fun z : Fin (s.map Prod.fst).length => z.val) same)

/-- The weighted supports of both single graphs are exact. Thus the
specified positive losses already suffice to rule out the full joint score. -/
theorem fails_of_check (v : Layout) (p : ScoreTable 0) (q : ScoreTable v.other) (s : Samples)
    (check : Check v p q s) : v.failsJoint := by
  obtain ⟨inj,nd,lt,lim,hits⟩ := check
  let P := corePrice 0
  let Q := corePrice v.other
  let a : ℤ := Q.m.normalWeight
  let b : ℤ := P.m.normalWeight
  let U (w : Word v.width) := a*P.readCap v.P v.a w
  let V (w : Word v.width) := b*Q.readCap v.Q v.b w
  let loss (j : Fin s.length) := s[j].2
  let word : Fin s.length ↪ Word v.width := ⟨_,samples_injective v s nd lt⟩
  apply incompatible_of_samples _ _ U V (fun w t => mul_le_mul_of_nonneg_left (P.read_le ..) (by dsimp [a]; positivity))
    (fun w t => mul_le_mul_of_nonneg_left (Q.read_le ..) (by dsimp [b]; positivity)) word loss
  · intro j i
    simpa only [word,Function.Embedding.coeFn_mk,loss,U,V,a,b,P,Q,p.read,q.read,p.read_cap,q.read_cap]
      using hits j i
  · let X := ∑ w : Word v.width, P.readCap v.P v.a w
    let Y := ∑ w : Word v.width, Q.readCap v.Q v.b w
    let L := ∑ j,(loss j:ℤ)
    let N : ℤ := inputCount v.width
    have mx : (P.den:ℤ)*X=(P.num:ℤ)*b*N := P.cap_total v.P v.a
      (fun x y h => Fin.ext (congrArg (fun t : Fin v.width => t.val) h))
    have my : (Q.den:ℤ)*Y=(Q.num:ℤ)*a*N := Q.cap_total v.Q v.b inj
    have cert : 5*((P.num:ℤ)*Q.den+(Q.num:ℤ)*P.den)*(a*b)*N ≤
        32*(P.den:ℤ)*Q.den*(a*b)*N+5*(P.den:ℤ)*Q.den*L := by
      dsimp only [budget] at lim
      dsimp only [P,Q,a,b,N,L,loss]
      exact_mod_cast lim
    dsimp only [U,V]
    simp only [←Finset.mul_sum,Nat.cast_mul]
    change 5*(a*X+b*Y-L)≤32*(a*b)*N
    have pos : (0:ℤ)<(P.den:ℤ)*(Q.den:ℤ) := Int.mul_pos (by exact_mod_cast P.den_pos) (by exact_mod_cast Q.den_pos)
    apply (mul_le_mul_iff_right₀ pos).mp
    linear_combination 5*a*(Q.den:ℤ)*mx + 5*b*(P.den:ℤ)*my + cert

structure Placement where
  extra : ℕ
  hats : ℕ
  leftRead : ℕ
  rightRead : ℕ
  reverse : Bool
  deriving DecidableEq

def Placement.on (p : Placement) (k : Fin 10) : Layout :=
  ⟨k,p.extra,p.hats,p.leftRead,p.rightRead,p.reverse⟩

abbrev Entry := Placement × Samples

def valid {k : Fin 10} (p : ScoreTable 0) (q : ScoreTable k) (row : Entry) : Bool :=
  decide (Check (row.1.on k) p q row.2)

theorem fails_of_mem {k : Fin 10} {p : ScoreTable 0} {q : ScoreTable k} {rows : List Entry}
    (checked : rows.all (valid p q)=true) {row : Entry} (mem : row∈rows) :
    (row.1.on k).failsJoint :=
  fails_of_check (row.1.on k) p q row.2 (of_decide_eq_true (List.all_eq_true.mp checked row mem))

end Levine.Mixed
