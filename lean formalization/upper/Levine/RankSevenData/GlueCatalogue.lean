import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Find
import Mathlib.Data.List.Nodup

/-! Split a binary subspace into its even words and, when present, a
single odd coset. Taking the least representative of that coset enumerates
all exterior projections without ranging over arbitrary subsets of a cube. -/

namespace Levine.RankSeven.GlueCatalogue

def evens (L : List ℕ) := L.map (2*·)
def odds (L : List ℕ) (b : ℕ) := L.map (fun u=>2*(b ^^^ u)+1)
def joined (L : List ℕ) (b : ℕ) := evens L ++ odds L b
def representatives (t : ℕ) (L : List ℕ) :=
  (List.range (2^t)).filter (fun b=>L.all (fun u=>decide (b≤b ^^^ u)))

def roster : ℕ → List (List ℕ)
  | 0 => [[0]]
  | t+1 => (roster t).flatMap (fun L=>evens L :: (representatives t L).map (joined L))

private theorem ee (a b : ℕ) : (2*a) ^^^ (2*b)=2*(a ^^^ b) := by
  simpa only [Nat.bit_false_apply] using Nat.xor_bit false a false b

private theorem oe (a b : ℕ) : (2*a+1) ^^^ (2*b)=2*(a ^^^ b)+1 := by
  simpa only [Nat.bit_false_apply,Nat.bit_true_apply] using Nat.xor_bit true a false b

private theorem oo (a b : ℕ) : (2*a+1) ^^^ (2*b+1)=2*(a ^^^ b) := by
  simpa only [Nat.bit_false_apply,Nat.bit_true_apply] using Nat.xor_bit true a true b

private theorem in_evens (L : List ℕ) (k : ℕ) : (2*k∈evens L ↔ k∈L) :=
  ⟨fun h=>by
    obtain ⟨x,hx,e⟩:=List.mem_map.mp h
    exact (show x=k by omega) ▸ hx,
   fun h=>List.mem_map_of_mem h⟩

private theorem no_odd (L : List ℕ) (k : ℕ) : 2*k+1∉evens L := by
  intro h
  obtain ⟨_,_,e⟩:=List.mem_map.mp h
  omega

private theorem no_even (L : List ℕ) (b k : ℕ) : 2*k∉odds L b := by
  intro h
  obtain ⟨x,_,e⟩:=List.mem_map.mp h
  change 2*(b ^^^ x)+1=2*k at e
  omega

private theorem in_odds (L : List ℕ) (b k : ℕ) : (2*k+1∈odds L b ↔ (b ^^^ k)∈L) := by
  constructor
  · intro h
    obtain ⟨x,hx,e⟩:=List.mem_map.mp h
    change 2*(b ^^^ x)+1=2*k+1 at e
    have eq : b ^^^ x=k := by omega
    rw [←eq,Nat.xor_cancel_left]
    exact hx
  · intro h
    exact List.mem_map.mpr ⟨_,h,by simp [Nat.xor_cancel_left]⟩

private theorem nodup_evens {L : List ℕ} (nd : L.Nodup) : (evens L).Nodup :=
  nd.map (fun _ _ eq=>by omega)

private theorem nodup_joined {L : List ℕ} (nd : L.Nodup) (b : ℕ) : (joined L b).Nodup := by
  apply List.Nodup.append (nodup_evens nd) (nd.map (fun x y h=>Nat.xor_right_injective (show b ^^^ x=b ^^^ y by omega)))
  intro x hx ho
  obtain ⟨k,_,rfl⟩:=List.mem_map.mp hx
  exact no_even _ _ _ ho

theorem covers (t : ℕ) (P : ℕ → Prop) (zero : P 0)
    (add : ∀ x y,P x → P y → P (x ^^^ y)) (short : ∀ x,P x → x<2^t) :
    ∃ L∈roster t,L.Nodup ∧ ∀ x,x∈L ↔ P x := by
  classical
  induction t generalizing P with
  | zero =>
    refine ⟨[0],by simp [roster],by simp,?_⟩
    intro x
    simp only [List.mem_singleton]
    exact ⟨fun eq=>eq ▸ zero,fun h=>by have := short x h;omega⟩
  | succ t ih =>
    let R (x : ℕ) := P (2*x)
    have rz : R 0 := zero
    have ra (a b : ℕ) (ha : R a) (hb : R b) : R (a ^^^ b) := by
      change P (2*(a ^^^ b));rw [←ee];exact add _ _ ha hb
    have rs (x : ℕ) (h : R x) : x<2^t := by
      have sm:=short _ h
      change 2*x < 2^(t+1) at sm
      rw [pow_succ] at sm
      omega
    obtain ⟨L,mem,nd,rep⟩:=ih R rz ra rs
    have shape (x : ℕ) : ∃ k,x=2*k ∨ x=2*k+1 := ⟨x/2,by omega⟩
    by_cases hasOdd : ∃ b,P (2*b+1)
    · let b:=Nat.find hasOdd
      have hb : P (2*b+1) := Nat.find_spec hasOdd
      have rank : b<2^t := by
        have sm:=short _ hb
        rw [pow_succ] at sm
        omega
      have allowed : b∈representatives t L := by
        apply List.mem_filter.mpr
        refine ⟨List.mem_range.mpr rank,List.all_eq_true.mpr ?_⟩
        intro u hu
        apply decide_eq_true (Nat.find_min' hasOdd ?_)
        simpa only [oe] using add _ _ hb ((rep _).mp hu)
      refine ⟨joined L b,List.mem_flatMap.mpr ⟨L,mem,List.mem_cons_of_mem _ (List.mem_map_of_mem allowed)⟩,
        nodup_joined nd b,?_⟩
      intro x
      obtain ⟨k,rfl|rfl⟩:=shape x
      · simpa only [joined,List.mem_append,in_evens,not_false_eq_true,no_even,or_false] using rep k
      · simp only [joined,List.mem_append,no_odd,false_or,in_odds]
        rw [rep]
        constructor
        · intro h
          have val:=add _ _ hb h
          rw [oe,Nat.xor_cancel_left] at val
          exact val
        · intro h
          change P (2*(b ^^^ k))
          rw [←oo]
          exact add _ _ hb h
    · refine ⟨evens L,List.mem_flatMap.mpr ⟨L,mem,List.mem_cons_self ..⟩,nodup_evens nd,?_⟩
      intro x
      obtain ⟨k,rfl|rfl⟩:=shape x
      · exact (in_evens L k).trans (rep k)
      · exact ⟨fun impossible=>(no_odd _ _ impossible).elim,fun h=>(hasOdd ⟨_,h⟩).elim⟩

end Levine.RankSeven.GlueCatalogue
