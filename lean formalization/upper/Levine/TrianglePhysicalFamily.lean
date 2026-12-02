import Levine.TriangleFamily
import Levine.TriangleGeometry

/-! Closing the repeated-triangle family for the actual maximizing
anchor and the two selectors on the entire physical cube. -/

namespace Levine.Triangle

open FiniteGame Anchor CutSpace QuotientBridge GraphRelabel Finset
open scoped BigOperators Classical

private theorem mass_reindex {n : ℕ} (c : GraphRelabel.Change) (p : Word n → Prop) :
    Price.mass (p ∘ c.word)=Price.mass p := by
  unfold Price.mass
  cases b : c.reverseAll
  · simp [Function.comp,GraphRelabel.Change.word,b]
  · have E := (flipEquiv n).sum_comp (fun x => if p x then (1:ℝ) else 0)
    dsimp only [flipEquiv,Equiv.coe_fn_mk] at E
    simp only [Function.comp_apply,GraphRelabel.Change.word,b,if_true,E]

private theorem errors_reindex {n : ℕ} (c : GraphRelabel.Change) (h : Word n → Word 3)
    (r : Word n → Fin 16) (a : Fin 16) :
    Price.bitErrors (h ∘ c.word) (r ∘ c.word) a=Price.bitErrors h r a ∧
    Price.groupErrors (h ∘ c.word) (r ∘ c.word) a=Price.groupErrors h r a :=
  ⟨mass_reindex c (fun x => Price.wrong (h x) (r x) ∧ Price.difference (h x) (r x)=a.val),
   mass_reindex c (fun x => Price.wrong (h x) (r x) ∧ Price.difference (h x) (r x)≠a.val)⟩

private def referenceOrder (b : Bool) : Equiv.Perm (Fin 3) := if b then Equiv.refl _ else Equiv.swap 1 2

private def referenceHeads {n : ℕ} (b : Bool) (e : Fin 3 ↪ Fin n) := (referenceOrder b).symm.toEmbedding.trans e

private theorem reference_range {n : ℕ} (b : Bool) (e : Fin 3 ↪ Fin n) :
    Set.range (referenceHeads b e)=Set.range e := by
  ext j
  constructor
  · rintro ⟨i,rfl⟩
    exact ⟨(referenceOrder b).symm i,rfl⟩
  · rintro ⟨i,rfl⟩
    exact ⟨referenceOrder b i,by simp [referenceHeads]⟩

theorem RepeatedRealization.projected {n : ℕ} {hn : 0<n} {g : Strategy n}
    {T : Three →ₗ[Bit] Observations n} {y : Observations n} (R : RepeatedRealization hn g T y)
    (hT : Maximizes (halfRange hn g) T) (hy : 16/5<exterior (halfRange hn g) T y)
    (ex : Fin 3 ↪ Fin n) (p : Equiv.Perm (Fin 3)) (hp : ∀ i, R.heads i=ex (p i)) :
    ∃ C : ProjectedChart ex g (fun j t => T t j) (physicalWord n y) (exterior (halfRange hn g) T y),
      C.order=p ∧ C.reversed=R.change.reverseAll := by
  let S := extend T y
  let i := OrderedChart.head hn g S
  let j := OrderedChart.tail hn g S
  let f := fun x => selectedLabel S (g x)
  let c := R.change
  let H := Price.hats (R.place ∘ R.record.graph.heads)
  let F := fun x => SevenPhysical.label (c.selector f x)
  have hats : (fun x => chartWord c.reverseAll (headWord ex x ∘ p))=H ∘ c.word := by
    funext x t
    have Ht := hp t
    change R.place (R.record.graph.heads t)=ex (p t) at Ht
    cases b : c.reverseAll <;> simp [Function.comp,chartWord,headWord,H,Price.hats,
      GraphRelabel.Change.word,FiniteGame.flip,b,Ht]
  have code : actualCode c S g=F ∘ c.word := rfl
  have ar := R.admissible hT hy
  rw [oldSlot_normal] at ar
  have rows := bounds_change c i j f (physical_bounds hn g hT y i j f (OrderedChart.range_eq hn g _)).1
  have price := R.record.local_errors_of_rows _ _ _ _ rows R.place R.edges _ ar hy
  let C : ProjectedChart ex g (fun j t => T t j) (physicalWord n y) (exterior (halfRange hn g) T y) :=
    { order := p
      reversed := c.reverseAll
      read := actualCode c S g
      a := oldNormal c
      admissible := ar
      proj := oldCoordinate c
      fourth := fourthCoordinate c
      fiber := old_coordinate_fiber c
      separates := old_fourth_separate c
      old_read := actualCode_old c T y g
      fourth_read := actualCode_fourth c T y g
      prices := by
        dsimp only
        rw [hats,code,(errors_reindex c H F _).1,(errors_reindex c H F _).2]
        exact price }
  exact ⟨C,rfl,rfl⟩

/-- If every high extension is a realized repeated-triangle graph,
the third or fourth alternative in `HighFamilyCover` follows. The
realization only specifies a listed graph, a coordinate change, and
the embedding of its ordered edges in the actual hat indices. -/
theorem physical_triangle_family {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (hT : Maximizes (halfRange hn g) T)
    (charts : ∀ y, 16/5<exterior (halfRange hn g) T y → Nonempty (RepeatedRealization hn g T y)) :
    let B := exterior (halfRange hn g) T
    bestValue hn g ≤ 3/10+upperEnvelope/4 ∨
      ∃ (A : Finset (Observations n)) (J : ℝ), A.Nonempty ∧ 0≤J ∧
        (∑ y∈A,B y) ≤ (A.card:ℝ)*(3+upperEnvelope/2-J) ∧
        (∑ y∈Aᶜ,max (B y-16/5) 0) ≤ (A.card:ℝ)*J := by
  by_cases small : bestValue hn g ≤ 3/10+upperEnvelope/4
  · exact Or.inl small
  obtain ⟨y₀,high₀⟩ := positive_high hn g T (by linarith [floor_le_upperEnvelope])
  obtain ⟨R₀⟩ := charts y₀ high₀
  let b := R₀.change.reverseAll
  let ex := referenceHeads b R₀.heads
  have eq : ∀ i, R₀.heads i=ex (referenceOrder b i) := by intro i; simp [ex,referenceHeads]
  obtain ⟨ref,hp,hb⟩ := R₀.projected hT high₀ ex (referenceOrder b) eq
  have frozen : ∀ t : Word 3, t ∘ ref.order=if ref.reversed then t else reverseWord t := by
    rw [hp,hb]
    exact (by decide : ∀ b t, t ∘ referenceOrder b=if b then t else reverseWord t) b
  apply common_triangle_family hn g T ex (fun j t => T t j) (fun t j k h => congrFun h t) y₀ high₀ ref frozen
  intro y high
  obtain ⟨R⟩ := charts y high
  have together : Set.range ex=Set.range R.heads := (reference_range b R₀.heads).trans
    ((R₀.heads_fixed hT high₀).trans (R.heads_fixed hT high).symm)
  obtain ⟨p,placement⟩ := permute_common_heads ex R.heads together
  obtain ⟨C,_,_⟩ := R.projected hT high ex p placement
  exact ⟨C⟩

end Levine.Triangle
