import Levine.SevenProductMean
import Levine.SevenProductCube

/-! Transport of a checked price ledger under changes of hat and slot
names. A frequency of the target chart may use any source frequency
with the same cost and the corresponding product signs. -/

namespace Levine.SevenProduct
open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

structure CostTransport (source target : Fin 30) where
  hats : Fin 7 ≃ Fin 7
  slots : Square ≃ Square
  frequency : State → State
  phases : ∀ u j,phase u (frequency j)=phase (slots u) j
  coefficients : ∀ j u,cubeCoefficient source (frequency j) u=cubeCoefficient target j (hats u)

def CostTransport.identity (k : Fin 30) : CostTransport k k :=
  ⟨Equiv.refl _,Equiv.refl _,id,fun _ _ => rfl,fun _ _ => rfl⟩

private theorem indexed_parts {I : Type*} (xs : List I) (slots : I → List Square) :
    (List.finRange xs.length).flatMap (fun i => slots (xs.get i))=xs.flatMap slots := by
  rw [← List.flatMap_map,← List.ofFn_eq_map,List.ofFn_get]

private theorem indexed_sum {I : Type*} (xs : List I) (f : I → ℤ) :
    (∑ i : Fin xs.length,f (xs.get i))=(xs.map f).sum := by
  rw [← List.sum_ofFn]
  change (List.ofFn (f ∘ xs.get)).sum = (xs.map f).sum
  rw [← List.map_ofFn,List.ofFn_get]

noncomputable def certificate_of_congruent_ledger {n : ℕ} {hn : 0<n} {g : Strategy n}
    {T : Three →ₗ[Bit] Observations n} {y z : Observations n}
    (A : Chart hn g T y) (B : Chart hn g T z) (hT : Maximizes (halfRange hn g) T)
    (k : Fin 30) (fit : (survivor k).Matches A B) (align : Aligned A.change B.change
      (survivor k).P (survivor k).Q) (source : Fin 30) (G : CostTransport source k)
    (L : Ledger) (verified : L.Verified source) :
    Nonempty (JointCertificate hn g T y z) := by
  classical
  let v := survivor k
  obtain ⟨σ₀,s₀,unit₀,read⟩ := align
  let σ := G.slots.trans σ₀
  let s (u : Square) := s₀ (G.slots u)
  have unit (u : Square) : |s u|=1 := unit₀ _
  let hatCore := G.hats.toEmbedding.trans A.hats
  let edges (u : Square) := reorder (s u) A.change.reverseAll (originalEdges hn g T y z (σ u))
  obtain ⟨xs,slots,budget⟩ := L.allocate verified hatCore edges
  let group := xs.get
  let P : Partition xs.length :=
    ⟨fun i => locatedSlots (group i),by
      rw [indexed_parts]
      exact (slots.nodup_iff).2 (List.nodup_finRange _),by
      intro u
      rw [indexed_parts]
      exact slots.mem_iff.mpr (List.mem_finRange u)⟩
  let left (x : Word n) (r : Code) := (Gauge.ofChange A.change).score id (restrict A.hats x) r
  let right (x : Word n) (r : Code) := (Gauge.ofChange B.change).score (canonicalRight v) (restrict A.hats x) r
  have rev : v.reverse=(B.change.reverseAll != A.change.reverseAll) := by
    obtain ⟨_,_,_,r,_⟩ := fit
    exact r
  have left_bound := A.score_bounds hT A.hats id (fun _ => rfl)
  have right_bound := B.score_bounds hT A.hats (canonicalRight v) (common_hats A B k fit)
  refine ⟨{groups := xs.length,part := fun u => P.part (σ.symm (AnchorPrice.threeEquiv.symm u))
           p := fun x a => (left x (SevenPhysical.label a):ℝ)/8
           q := fun x b => (right x (SevenPhysical.label b):ℝ)/8
           pMax := 0,qMax := 0,price := fun j => ((group j).ray.price:ℝ)/4
           cap := fun j x => (group j).ray.cap source (restrict (group j).e (A.change.word x))
           rowY := ?_,rowZ := ?_,pointwise := ?_,weight := ?_,total := ?_}⟩
  · rw [mean_expect,Fintype.expect_eq_sum_div_card,← Finset.sum_div,div_right_comm,
      ← Fintype.expect_eq_sum_div_card,← mean_expect,le_div_iff₀ (by norm_num)]
    simpa only [left,mul_comm] using left_bound
  · rw [mean_expect,Fintype.expect_eq_sum_div_card,← Finset.sum_div,div_right_comm,
      ← Fintype.expect_eq_sum_div_card,← mean_expect,le_div_iff₀ (by norm_num)]
    simpa only [right,mul_comm] using right_bound
  · intro d x α β comp
    obtain ⟨i,rfl,rfl⟩ := states_complete α β comp
    obtain ⟨j,hp,hq,hs⟩ := read i
    let j₀ := G.frequency j
    have aligned (u : Square) : phase u j₀=s u*phase (σ u) i := (G.phases u j).trans (hs _)
    let l := group d
    let w := restrict l.e (A.change.word x)
    have gs := grouped_score hn g T y z A.change s σ unit i j₀ aligned l P d rfl x
    have core (u : Fin 7) : w (coreHat l.ray.extra u)=restrict A.hats (A.change.word x) (G.hats u) := by
      simp only [w,restrict,l.core_eq,hatCore,Function.Embedding.trans_apply,Equiv.coe_toEmbedding]
    have rows : left x (first i)+right x (second i)=
        ∑ u,cubeCoefficient source j₀ u*indicator (w (coreHat l.ray.extra u)) := by
      calc
        _ = ∑ u,cubeCoefficient k j u*indicator (restrict A.hats (A.change.word x) u) :=
          (read_scores A.change B.change v rev A.hats i j hp hq x).trans
            (reads_as_cube k j (restrict A.hats (A.change.word x)))
        _ = ∑ u,cubeCoefficient k j (G.hats u)*indicator (restrict A.hats (A.change.word x) (G.hats u)) :=
          (G.hats.sum_comp (fun u => cubeCoefficient k j u*indicator (restrict A.hats (A.change.word x) u))).symm
        _ = _ := by simp only [j₀,G.coefficients,core]
    have cut := Finset.le_sup' (f:=l.ray.eval source w) (mem_univ j₀)
    have realCut :
        128*((l.ray.terms.map (fun t => l.ray.arrow t w j₀)).sum:ℝ)+
          7*(l.ray.price:ℝ)*((left x (first i):ℝ)+(right x (second i):ℝ)) ≤
        (univ.sup' univ_nonempty (l.ray.eval source w):ℤ) := by
      rw [← Int.cast_add]
      exact_mod_cast (show 128*_+7*(l.ray.price:ℤ)*(left x (first i)+right x (second i))≤_ by
        rw [rows]
        exact cut)
    have eq (r : Code) : SevenPhysical.label (Triangle.decode r)=r :=
      Triangle.decode_injective (Triangle.decode_label _)
    rw [gs]
    simp only [Product.loss,eq,Pi.zero_apply,Ray.cap]
    dsimp only [l,w] at realCut ⊢
    linarith
  · have someSlot := P.locate 0
    obtain ⟨i,_⟩ := someSlot
    have single := (group i).price
    have one : (2:ℝ)≤((group i).ray.price:ℝ) := by exact_mod_cast single.1
    have nonnegative (u : Fin xs.length) (_ : u∈(univ : Finset (Fin xs.length))) : 0≤((group u).ray.price:ℝ) := by positivity
    have h := one.trans (Finset.single_le_sum nonnegative (mem_univ i))
    rw [← Finset.sum_div]
    linarith
  · simp only [map_zero,zero_add]
    have localBudget (i : Fin xs.length) := (group i).cap_budget A.change
    have collective := Finset.sum_le_sum (s:=univ) fun i _ => localBudget i
    rw [← Finset.sum_div] at collective
    have B : (∑ i, ((group i).ray.ceiling:ℝ))≤4194304 := by
      exact_mod_cast (show (∑ i, (group i).ray.ceiling)≤4194304 by
        rw [indexed_sum xs (fun x => x.ray.ceiling)]
        exact budget)
    apply le_trans (le_of_eq ?_) (collective.trans (by linarith))
    apply Finset.sum_congr rfl
    intro i _
    ring

end Levine.SevenProduct
