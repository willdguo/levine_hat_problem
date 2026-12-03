import Levine.RankSevenPrice
import Levine.RankSevenSpectrum

/-! On a marked subgraph, every coloring of its distinct vertices extends
to the whole physical graph. Thus the projected cut space is exactly the
cut space of the marked subgraph. A directed label contributes its actual
signed score on the marked subgraph. On the other edges its contribution
is bounded by the unsigned hit. -/

namespace Levine.RankSeven.Cores

open Anchor CutSpace QuotientBridge FiniteGame WeightedCuts Finset SpaceCensus
open scoped BigOperators Classical

variable {n r : ℕ}

def restrictEdges (E : Finset Point) : (Point→Bit)→ₗ[Bit] (E→Bit) :=
  LinearMap.pi fun v=>LinearMap.proj v.val

def incidence {E : Finset Point} (A B : E→Fin r) : Observations r→ₗ[Bit] (E→Bit) :=
  LinearMap.pi fun v=>(LinearMap.proj (A v) : Observations r→ₗ[Bit] Bit)+LinearMap.proj (B v)

structure Placement (E : Finset Point) (i j : Point→Fin n) (A B : E→Fin r) where
  labels : Fin r ↪ Fin n
  first : ∀ v : E,i v.val=labels (A v)
  second : ∀ v : E,j v.val=labels (B v)

theorem all_colors {α : Type*} [Zero α] (labels : Fin r ↪ Fin n) (y : Fin r→α) :
    ∃ x : Fin n→α,x ∘ labels=y := by
  classical
  let x (t : Fin n) := if h:∃u,labels u=t then y h.choose else 0
  refine ⟨x,funext fun u=>?_⟩
  have h : ∃v,labels v=labels u := ⟨u,rfl⟩
  change x (labels u)=_
  dsimp only [x]
  rw [dif_pos h,labels.injective h.choose_spec]

theorem cut_image {E : Finset Point} {i j : Point→Fin n} {A B : E→Fin r}
    (p : Placement E i j A B) :
    (LinearMap.range (cutMap i j)).map (restrictEdges E)=LinearMap.range (incidence A B) := by
  have law (x : Observations n) :
      restrictEdges E (cutMap i j x)=incidence A B (x ∘ p.labels) := by
    funext v
    change x (i v.val)+x (j v.val)=x (p.labels (A v))+x (p.labels (B v))
    rw [p.first,p.second]
  ext c
  constructor
  · rintro ⟨_,⟨x,rfl⟩,rfl⟩
    exact ⟨x ∘ p.labels,(law x).symm⟩
  · rintro ⟨y,rfl⟩
    obtain ⟨x,hx⟩ := all_colors p.labels y
    exact ⟨_,LinearMap.mem_range_self _ x,(law x).trans (congrArg (incidence A B) hx)⟩

theorem core_equations {E : Finset Point} {i j : Point→Fin n} {A B : E→Fin r}
    (p : Placement E i j A B) (l : Module.Dual Bit (E→Bit)) :
    (∀ c∈LinearMap.range (cutMap i j), l (restrictEdges E c)=0) ↔
      ∀ x : Observations r,l (incidence A B x)=0 := by
  constructor
  · intro all x
    have inside : incidence A B x∈(LinearMap.range (cutMap i j)).map (restrictEdges E) := by
      rw [cut_image p];exact LinearMap.mem_range_self _ x
    obtain ⟨c,hc,eq⟩ := inside
    rw [←eq];exact all c hc
  · intro all c hc
    have inside : restrictEdges E c∈LinearMap.range (incidence A B) :=
      cut_image p ▸ (show restrictEdges E c∈(LinearMap.range (cutMap i j)).map (restrictEdges E) from ⟨c,hc,rfl⟩)
    obtain ⟨x,eq⟩ := inside;rw [←eq];exact all x

theorem packed_equations {E : Finset Point} {i j : Point→Fin n} {A B : E→Fin r}
    (p : Placement E i j A B) (l : Module.Dual Bit (E→Bit)) (k : Fin 37)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 7 k.val)) :
    (((l.comp (restrictEdges E)).comp (Ambient.packed 7 k.val))∈
      (Ambient.physicalSpace (r:=7) (k:=k.val) (LinearMap.range (cutMap i j))).dualAnnihilator) ↔
        ∀ x : Observations r,l (incidence A B x)=0 := by
  let T := Ambient.physicalSpace (r:=7) (k:=k.val) (LinearMap.range (cutMap i j))
  let iso := Spectrum.charts i j image (Ambient.seven_rank k)
  change _∈T.dualAnnihilator ↔ _
  rw [← core_equations p l,T.mem_dualAnnihilator]
  constructor
  · intro zero c hc
    obtain ⟨v,eq⟩ := iso.surjective ⟨c,hc⟩
    have eq' : Ambient.packed 7 k.val v.val=c := congrArg Subtype.val eq
    rw [←eq'];exact zero v.val v.property
  · intro zero x hx
    exact zero (Ambient.packed 7 k.val x) hx

def signedMaximum {E : Finset Point} (A B : E→Fin r) (w : Point→ℕ)
    (c : Point→Bool) (y : Word r) (a b : Four) : ℤ :=
  ∑ v,edgeWeight w v * if hv:v∈E then
    positiveHit (y (A ⟨v,hv⟩)) (y (B ⟨v,hv⟩)) (member a v)-
    positiveHit (y (A ⟨v,hv⟩)) (y (B ⟨v,hv⟩)) (member b v)
    else indicator (c v && member (a+b) v)

def compatible {E : Finset Point} (A B : E→Fin r) (c : Point→Bool) (y : Word r) :=
  ∀ v : E,c v.val=(y (A v) != y (B v))

noncomputable def cap {E : Finset Point} (A B : E→Fin r) (w : Point→ℕ) (c : Point→Bool) : ℤ :=
  univ.sup' univ_nonempty fun f : Word r × Four × Four=>
    if compatible A B c f.1 then signedMaximum A B w c f.1 f.2.1 f.2.2 else 0

theorem signed_upper {E : Finset Point} {i j : Point→Fin n} {A B : E→Fin r}
    (p : Placement E i j A B) (w : Point→ℕ) (x : Word n) (a b : Four) :
    hitsAt w i j x a-hitsAt w i j x b≤cap A B w (active i j x) := by
  let y : Word r := x ∘ p.labels
  have eq : compatible A B (active i j x) y := by
    intro v;simp only [active,p.first v,p.second v,y,Function.comp_apply]
  have top := le_sup' (s:=(univ : Finset (Word r × Four × Four)))
    (fun f=>if compatible A B (active i j x) f.1 then
      signedMaximum A B w (active i j x) f.1 f.2.1 f.2.2 else 0) (mem_univ (y,a,b))
  change (if compatible A B (active i j x) y then signedMaximum A B w (active i j x) y a b else 0)≤_ at top
  rw [if_pos eq] at top
  apply le_trans _ top
  simp only [hitsAt,←sum_sub_distrib,←mul_sub,signedMaximum]
  apply sum_le_sum
  intro v _
  have hn : 0≤edgeWeight w v := sum_nonneg fun _ _=>by split <;> positivity
  apply mul_le_mul_of_nonneg_left _ hn
  by_cases hv:v∈E
  · simp only [dif_pos hv,y,Function.comp_apply,p.first ⟨v,hv⟩,p.second ⟨v,hv⟩,le_refl]
  · rw [dif_neg hv]
    have atom : ∀ p q : Bool,∀ s t : Bit,
        positiveHit p q (decide (s≠0))-positiveHit p q (decide (t≠0))≤
          indicator ((p != q) && decide (s+t≠0)) := by decide
    simpa only [active,member,QuotientBridge.dot_add] using atom (x (i v)) (x (j v)) (CutSpace.dot a v) (CutSpace.dot b v)

theorem price {E : Finset Point} (d : Levine.Catalogue.Diagram n) {A B : E→Fin r}
    (p : Placement E d.first d.second A B) (w : Point→ℕ) (positive : 0<∑ t,w t)
    (mean : 5*QuotientBridge.rangeSum (cutMap d.first d.second) (fun c=>cap A B w (bits c))
      ≤16*(Nat.card (LinearMap.range (cutMap d.first d.second)):ℤ)*(∑ t,(w t:ℤ))) :
    VisibleCensus.priceCheck d w :=
  price_cut d w positive (cap A B w) (signed_upper p w) mean

end Levine.RankSeven.Cores
