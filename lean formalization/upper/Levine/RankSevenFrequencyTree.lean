import Levine.RankSevenCosets
import Levine.RankSevenSumFree

/-! A frequency either belongs to the annihilator or is absent. In the first
case translation by that frequency permutes the annihilator and doubles its
sum when the two translates are added. In the second case the entire coset
of the previously known frequencies is absent. At a leaf each syndrome occurs
at most once, so sixteen nonnegative upper bounds suffice. -/

namespace Levine.RankSeven.FrequencyTree

open Anchor Quotient RankEight.Fourier SpaceCensus SpaceCensus.Packed Finset
open scoped BigOperators Classical

abbrev Planes := List ℕ

def tag (w : Code) : Fin 16 := ⟨w.val%16,Nat.mod_lt _ (by decide)⟩

theorem encoded_tag (x : Q) : tag (encoded x)=Ambient.syndrome (r:=7) x := by
  obtain ⟨u,hu⟩ := Cosets.word_exists x
  have eq := congrArg encoded hu
  rw [encoded_vector] at eq
  apply Fin.ext
  change (encoded x).val%16=_
  rw [←eq]
  change (16*u.val+(Ambient.syndrome (r:=7) x).val)%16=_
  omega

private theorem add_word (x : Q) (z : Code) : encoded (x+vector z)=wordXor (encoded x) z := by
  apply wordEquiv.injective
  change vector (encoded _)=vector (wordXor _ _)
  rw [vector_encoded,vector_xor,vector_encoded]

def startMask := (fullMask ^^^ Caps.scope 0) ||| 1

def shifted (q : Planes) (z : Code) := GradientPacked.plus q (q.map (shift z))

def doubled (known : List Code) (z : Code) := known ++ known.map (fun v=>wordXor v z)

def discard (domain : ℕ) (known : List Code) (z : Code) :=
  domain &&& (fullMask ^^^ SumFree.excMask (known.map (fun v=>wordXor v z)))

def accepts (q : Planes) (offset domain : ℕ) (b : Fin 16→ℕ) (s : Fin 16) :=
  let flag := domain &&& Caps.scope s
  (flag &&& below q (offset+b s+1))==flag

def leaf (q : Planes) (offset domain limit : ℕ) (b : Fin 16→ℕ) :=
  decide ((∑ s,b s)≤limit) && (List.finRange 16).all (accepts q offset domain b)

inductive Tree where
  | stop (bounds : Fin 16→ℕ)
  | split (z : Code) (present absent : Tree)

def check (q : Planes) (offset domain limit : ℕ) (known : List Code) : Tree→Bool
  | .stop b => leaf q offset domain limit b
  | .split z t f =>
    check (shifted q z) (2*offset) (domain &&& shift z domain) (2*limit) (doubled known z) t &&
      check q offset (discard domain known z) limit known f

def score (q : Planes) (offset : ℕ) (x : Q) : ℤ := (value q (encoded x):ℤ)-offset

private theorem diagonal {T : Submodule Bit Q} (cover : T⊔LinearMap.range (Ambient.formal 7)=⊤)
    {q : Planes} {offset domain limit : ℕ} {b : Fin 16→ℕ}
    (valid : ∀ x : orthogonal T,domain.testBit (encoded x.val).val=true)
    (ok : leaf q offset domain limit b=true) :
    (∑ x : orthogonal T,score q offset x.val)≤limit := by
  obtain ⟨total,all⟩ := (show ((∑ s,b s)≤limit) ∧ _ from by simpa only [leaf,Bool.and_eq_true,decide_eq_true_eq] using ok)
  let t (x : orthogonal T) := Ambient.syndrome (r:=7) x.val
  have term (x : orthogonal T) : score q offset x.val≤(b (t x):ℤ) := by
    have bit := congrArg (fun n:ℕ=>n.testBit (encoded x.val).val)
      (beq_iff_eq.mp (List.all_eq_true.mp all (t x) (List.mem_finRange _)))
    have sc : (Caps.scope (t x)).testBit (encoded x.val).val=true := by simp [Caps.scope_at,t]
    simp only [Nat.testBit_and,sc,valid,Bool.true_and] at bit
    have bound := (below_spec _ _ _).mp bit
    unfold score
    omega
  have inj : Function.Injective t := Ambient.syndrome_injective T cover
  have allCap : (∑ x : orthogonal T,(b (t x):ℤ))≤∑ s : Fin 16,(b s:ℤ) := by
    rw [←sum_image (f:=fun s=>(b s:ℤ)) (g:=t) (fun _ _ _ _ e=>inj e)]
    exact sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun i _ _=>by positivity)
  exact (sum_le_sum fun x _=>term x).trans (allCap.trans (by exact_mod_cast total))

private theorem sound {T : Submodule Bit Q} (cover : T⊔LinearMap.range (Ambient.formal 7)=⊤)
    (t : Tree) (q : Planes) (offset domain limit : ℕ) (known : List Code)
    (inside : ∀ v∈known,vector v∈orthogonal T)
    (valid : ∀ x : orthogonal T,domain.testBit (encoded x.val).val=true)
    (ok : check q offset domain limit known t=true) :
    (∑ x : orthogonal T,score q offset x.val)≤limit := by
  induction t generalizing q offset domain limit known with
  | stop b => exact diagonal cover valid ok
  | split z _ _ ih jf =>
    obtain ⟨yes,no⟩ := (show _ ∧ _ from by simpa only [check,Bool.and_eq_true] using ok)
    by_cases mem : vector z∈orthogonal T
    · let u : orthogonal T := ⟨vector z,mem⟩
      have kin : ∀ v∈doubled known z,vector v∈orthogonal T := by
        intro v hv
        rcases List.mem_append.mp hv with h|h
        · exact inside _ h
        · obtain ⟨e,he,rfl⟩ := List.mem_map.mp h
          rw [vector_xor]
          exact (orthogonal T).add_mem (inside e he) mem
      have dom (x : orthogonal T) : (domain &&& shift z domain).testBit (encoded x.val).val=true := by
        rw [Nat.testBit_and,valid,shift_bit,←add_word]
        exact valid (x+u)
      have pay := ih _ _ _ _ _ kin dom yes
      have move (x : orthogonal T) : score (shifted q z) (2*offset) x.val =
          score q offset x.val + score q offset (x+u).val := by
        simp only [score,shifted,GradientPacked.plus_value,value_shift,←add_word,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat]
        change _ = _ + ((value q (encoded (x.val+vector z)):ℤ)-_)
        ring
      have again := Equiv.sum_comp (Equiv.addRight u) (fun x : orthogonal T=>score q offset x.val)
      change (∑ x : orthogonal T,score q offset (x+u).val)=_ at again
      simp only [move,sum_add_distrib,again,Nat.cast_mul,Nat.cast_ofNat] at pay
      omega
    · apply jf _ _ _ _ _ inside _ no
      intro x
      have miss : encoded x.val∉known.map (fun v=>wordXor v z) := by
        rintro h
        obtain ⟨v,hv,eq⟩ := List.mem_map.mp h
        have ex := congrArg vector eq
        rw [vector_xor,vector_encoded] at ex
        apply mem
        have both := (orthogonal T).sub_mem x.property (inside v hv)
        rw [←ex,add_sub_cancel_left] at both
        exact both
      simp [discard,Nat.testBit_and,Nat.testBit_xor,valid,at_fullMask,SumFree.mask_mem,miss]

theorem bound {T : Submodule Bit Q} (cover : T⊔LinearMap.range (Ambient.formal 7)=⊤)
    {q : Planes} {offset limit : ℕ} (t : Tree) (ok : check q offset startMask limit [0] t=true) :
    (∑ x : orthogonal T,score q offset x.val)≤limit := by
  apply sound cover t q offset startMask limit [0] _ _ ok
  · intro v hv
    have e : v=0 := by simpa using hv
    subst v
    exact (show vector (0:Code)=(0:Q) by decide) ▸ (orthogonal T).zero_mem
  · intro x
    by_cases hz : Ambient.syndrome (r:=7) x.val=0
    · have zero : x=(0:orthogonal T) := Ambient.syndrome_injective T cover (hz.trans (show (0:Fin 16)=Ambient.syndrome (r:=7) (0:Q) by decide))
      subst x
      have enc : encoded (0:Q)=0 := Fin.ext (by simp [encoded,encode])
      simp [startMask,enc]
    · simp [startMask,Nat.testBit_or,Nat.testBit_xor,Caps.scope_at,at_fullMask,hz]

end Levine.RankSeven.FrequencyTree
