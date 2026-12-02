import Levine.FourTableChecks

/-! Every possible restriction of a physical annihilator to the four
simplex coordinates is one of these 67 subspaces. The transition table
adjoins one generator at a time. Its correctness is checked on every
word, so it gives an exhaustive list for an arbitrary subspace. -/

namespace Levine.FourSubspaces

open Anchor CutSpace QuotientBridge
open scoped Classical

private theorem seed : ∀ x : Code, has 0 x=true ↔ x=0 := by decide
private theorem transitions_correct (i : Index) (g x : Code) :
    has (next i g) x=(has i x || has i (xor x g)) := (rowTests i).1 g x

private theorem zero_mem (i : Index) : has i 0=true := (rowTests i).2.1

private theorem add_mem (i : Index) (a b : Code) :
    has i a=true → has i b=true → has i (xor a b)=true := (rowTests i).2.2.1 a b

private theorem separate (i j : Index) (same : ∀ x, has i x=true ↔ has j x=true) : i=j := by
  rcases (rowTests i).2.2.2.2.2 j with eq|different
  · exact eq
  · exact (different (Bool.eq_iff_iff.mpr (same _))).elim

private theorem xor_cancel : ∀ x g : Code, xor (xor x g) g=x := by decide
private theorem xor_self : ∀ g : Code, xor g g=0 := by decide

private theorem generate_spec (W : Code → Prop) (zero : W 0)
    (add : ∀ x y,W x → W y → W (xor x y)) (l : List Code) (inside : ∀ x∈l,W x) :
    (∀ x,has (generate l) x=true → W x) ∧ (∀ x∈l,has (generate l) x=true) := by
  induction l with
  | nil =>
    refine ⟨fun x h => ?_,by simp⟩
    rwa [(seed x).mp h]
  | cons g l ih =>
    have wg := inside g (by simp)
    obtain ⟨sub,mem⟩ := ih (fun x hx => inside x (by simp [hx]))
    refine ⟨?_,?_⟩
    · intro x hx
      rw [generate,transitions_correct,Bool.or_eq_true] at hx
      rcases hx with left|right
      · exact sub _ left
      · simpa only [xor_cancel] using add _ g (sub _ right) wg
    · intro x hx
      rw [generate,transitions_correct,Bool.or_eq_true]
      rcases List.mem_cons.mp hx with rfl|h
      · exact Or.inr (by rw [xor_self,zero_mem])
      · exact Or.inl (mem _ h)

theorem covers_closed (W : Code → Prop) (zero : W 0)
    (add : ∀ x y,W x → W y → W (xor x y)) :
    ∃ i : Index, ∀ x,has i x=true ↔ W x := by
  classical
  let l := (List.finRange 16).filter (fun x => decide (W x))
  have member (x) : x∈l ↔ W x := by simp [l,List.mem_finRange]
  obtain ⟨sub,contains⟩ := generate_spec W zero add l (fun x hx => (member x).mp hx)
  exact ⟨generate l,fun x => ⟨sub x,fun h => contains x ((member x).mpr h)⟩⟩

theorem dimensions :
    (List.range 5).map (fun d => ((List.finRange 67).filter (fun i => (basis i).length==d)).length)
      =[1,15,35,15,1] := by decide +kernel

def functional (w : Code) : Module.Dual Bit Four := linear (pointOfNat w.val)

private theorem functional_zero : functional 0=0 := by
  apply LinearMap.ext
  intro x
  change dot (pointOfNat 0) x=0
  rw [show pointOfNat 0=0 by decide]
  simp [dot]

private theorem point_xor : ∀ a b : Code,
    pointOfNat (xor a b).val=pointOfNat a.val+pointOfNat b.val := by decide +kernel

private theorem functional_xor (a b : Code) : functional (xor a b)=functional a+functional b := by
  apply LinearMap.ext
  intro x
  change dot (pointOfNat (xor a b).val) x=dot (pointOfNat a.val) x + dot (pointOfNat b.val) x
  rw [point_xor,dot_add]

private theorem functional_injective : Function.Injective functional := by
  intro a b h
  have test : ∀ a b : Code, (∀ x : Code,dot (pointOfNat a.val) (pointOfNat x.val)=
      dot (pointOfNat b.val) (pointOfNat x.val)) → a=b := by decide +kernel
  exact test a b (fun x => by
    simpa only [functional,linear_apply] using congrArg (fun φ : Module.Dual Bit Four => φ (pointOfNat x.val)) h)

theorem all_functionals (φ : Module.Dual Bit Four) : ∃ w : Code, functional w=φ := by
  obtain ⟨t,ht⟩ := represent φ
  obtain ⟨w,hw⟩ := (by decide : ∀ v : Four, ∃ w : Code, pointOfNat w.val=v) t
  exact ⟨w,LinearMap.ext (fun x => by simpa only [functional,linear_apply,hw] using ht x)⟩

/-- Equality of sets of actual linear functionals, so the four-bit
list can be used directly with the range of the restriction map. -/
theorem covers_dual (J : Submodule Bit (Module.Dual Bit Four)) :
    ∃ i : Index, ∀ φ, φ∈J ↔ ∃ w : Code, has i w=true ∧ functional w=φ := by
  obtain ⟨i,hi⟩ := covers_closed (fun w => functional w∈J) (by change functional 0∈J; rw [functional_zero]; exact J.zero_mem)
    (fun a b ha hb => by change functional (xor a b)∈J; rw [functional_xor]; exact J.add_mem ha hb)
  refine ⟨i,fun φ => ⟨?_,?_⟩⟩
  · intro h
    obtain ⟨w,rfl⟩ := all_functionals φ
    exact ⟨w,(hi w).mpr h,rfl⟩
  · rintro ⟨w,h,rfl⟩
    exact (hi w).mp h

def space (i : Index) : Submodule Bit (Module.Dual Bit Four) where
  carrier := {φ | ∃ w : Code, has i w=true ∧ functional w=φ}
  zero_mem' := ⟨0,zero_mem i,functional_zero⟩
  add_mem' := by
    rintro _ _ ⟨a,ha,rfl⟩ ⟨b,hb,rfl⟩
    exact ⟨xor a b,add_mem i a b ha hb,functional_xor a b⟩
  smul_mem' := by
    rintro c _ ⟨w,hw,rfl⟩
    rcases (by decide : ∀ c : Bit, c=0 ∨ c=1) c with rfl|rfl
    · exact ⟨0,zero_mem i,by rw [zero_smul,functional_zero]⟩
    · exact ⟨w,hw,by rw [one_smul]⟩

private theorem mem_space (i : Index) (w : Code) : functional w∈space i ↔ has i w=true := by
  constructor
  · rintro ⟨a,ha,eq⟩
    exact functional_injective eq ▸ ha
  · intro h
    exact ⟨w,h,rfl⟩

/-- Exactly 67 images occur as four-bit subspaces. -/
noncomputable def allImages : Index ≃ Submodule Bit (Module.Dual Bit Four) :=
  Equiv.ofBijective space ⟨by
    intro i j eq
    exact separate i j (fun w => by rw [←mem_space i,←mem_space j,eq]), by
    intro J
    obtain ⟨i,hi⟩ := covers_dual J
    exact ⟨i,Submodule.ext (fun φ => (hi φ).symm)⟩⟩

/-- The table's chosen generators span the actual restricted
functionals. Therefore only their lifts need to be enumerated. -/
theorem span_basis (i : Index) :
    Submodule.span Bit {φ : Module.Dual Bit Four | ∃ w∈basis i, functional w=φ}=space i := by
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro _ ⟨w,hw,rfl⟩
    exact (mem_space i w).mpr (List.all_eq_true.mp (rowTests i).2.2.2.2.1 w hw)
  · rintro _ ⟨w,hw,rfl⟩
    let U := Submodule.span Bit {φ : Module.Dual Bit Four | ∃ w∈basis i,functional w=φ}
    have sub := (generate_spec (fun x => functional x∈U)
      (by change functional 0∈U; rw [functional_zero]; exact U.zero_mem)
      (fun x y hx hy => by change functional (xor x y)∈U; rw [functional_xor]; exact U.add_mem hx hy)
      (basis i) (fun a ha => Submodule.subset_span ⟨a,ha,rfl⟩)).1 w
    exact sub (by rwa [(rowTests i).2.2.2.1])


end Levine.FourSubspaces
