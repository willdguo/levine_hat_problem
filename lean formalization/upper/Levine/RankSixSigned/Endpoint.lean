import Levine.RankSixSigned.PageTotals

/-! A test for incidence with one of the hubs. If the test holds, the
colour of the chosen endpoint relative to the first hub is determined
by the cut. Its linear part vanishes when both the hub edge and the
chosen edge are uncut. Toggling both ends of an edge disjoint from the
hubs contradicts this conclusion. -/
namespace Levine.RankSixSigned

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalCutMasks
open GradientMixture GradientMask RankSeven.Ambient RankEight.Fourier
open FixedSpaces.Bridge (options)
open GraphicMinor.Codes (vector word vector_word)
open private pack_word from Levine.SmallCutWords
open scoped BigOperators

set_option maxHeartbeats 2000000

variable {m n : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

abbrev ColourCap := (Point → Bit) → Bit → ℤ

def markedSum (m : ℕ) (g : ColourCap) (a : Cells 6) (b : Bit) :=
  ∑ x : Members 6 m, g (signBits (field 251 x.val)) (pairing (vector a) (vector x.val) + b)

def forcesHub (m : ℕ) (w : Weights) (v : Point) (g : ColourCap) : Prop :=
  (¬ exceeds 6 251 m w (fun c => g c 0 + g c 1)) ∧
    ∀ (a : Cells 6) (b : Bit),
      16*(Fintype.card (Members 6 m):ℤ)*(∑ u,(w u:ℤ)) < 5*markedSum m g a b →
      ∀ x : Members 6 m, signBits (field 251 x.val) hub = 0 →
        signBits (field 251 x.val) v = 0 → pairing (vector a) (vector x.val) = 0

def touchesHub (i j : Point → Fin n) (v : Point) :=
  i v = i hub ∨ i v = j hub ∨ j v = i hub ∨ j v = j hub

private theorem toggle_both (D : Observations n →ₗ[Bit] Bit) (v : Point)
    (eq : ∀ X, cutMap i j X hub = 0 → D X = X (i v) + X (i hub))
    (zero : ∀ X, cutMap i j X hub = 0 → cutMap i j X v = 0 → D X = 0) :
    touchesHub i j v := by
  by_contra missing
  simp only [touchesHub,not_or] at missing
  let X : Observations n := fun u => if i v = u ∨ j v = u then 1 else 0
  have h : cutMap i j X hub = 0 := by
    change X (i hub) + X (j hub) = 0
    simp [X,missing.1,missing.2.1,missing.2.2.1,missing.2.2.2]
  have e : cutMap i j X v = 0 := by
    change X (i v) + X (j v) = 0
    simp only [X,true_or,or_true,if_true]
    decide
  have bad := zero X h e
  rw [eq X h] at bad
  simp [X,missing.1,missing.2.2.1] at bad

private theorem cap_incidence (rep : Represents 6 251 m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251))
    (rank : Module.finrank Bit (decode (Archive.basis 6 251)) = 6)
    (high : GraphRelabel.High i j f)
    (w : Weights) (pos : ∃ u,0<w u) (v : Point) (g : ColourCap)
    (force : forcesHub m w v g) (D : Observations n →ₗ[Bit] Bit) (b : Bit)
    (eq : ∀ X, cutMap i j X hub = 0 → D X = X (i v) + X (i hub))
    (bound : ∀ X, signedScore w i j X ≤ g (cutMap i j X) (D X+b)) :
    touchesHub i j v := by
  rcases pair_screen rep chart rank high w pos D (fun c t => g c (t+b)) bound with avg | ⟨L,hL,big⟩
  · have same (c : Point → Bit) : g c (0+b) + g c (1+b) = g c 0 + g c 1 := by
      rcases (by decide : ∀ a : Bit, a=0 ∨ a=1) b with rfl | rfl
      · rw [add_zero,add_zero]
      · rw [zero_add,show (1:Bit)+1=0 by decide,add_comm]
    exact (force.1 (by simpa only [same] using avg)).elim
  let l := L.comp (packed 6 251)
  let a : Cells 6 := word (fun t => l (GraphicMinor.coordinate t))
  have reads (x : Cells 6) : pairing (vector a) (vector x) = L (signBits (field 251 x)) := by
    rw [field_read]
    unfold a
    rw [GraphicMinor.Codes.vector_word,dual_ext]
    rfl
  have amount : 16*(Fintype.card (Members 6 m):ℤ)*(∑ u,(w u:ℤ)) <
      5*markedSum m g a b := by
    unfold exceeds at big
    rw [←Finset.mul_sum] at big
    simp only [markedSum,reads]
    linarith only [big]
  apply toggle_both D v eq
  intro X h e
  obtain ⟨x,hx⟩ := (cuts rep chart rank).surjective
    ⟨cutMap i j X,LinearMap.mem_range_self _ X⟩
  have cut : signBits (field 251 x.val) = cutMap i j X := by
    rw [field_read]
    exact congrArg Subtype.val hx
  rw [hL, ← cut, ← reads]
  exact force.2 a b amount x (by rw [cut,h]) (by rw [cut,e])

theorem incident_of_cap (model : PageModel i j) (rep : Represents 6 251 m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251))
    (rank : Module.finrank Bit (decode (Archive.basis 6 251)) = 6)
    (high : GraphRelabel.High i j f) (w : Weights) (pos : ∃ u,0<w u)
    (u : Fin 15) (hu : u ∈ free) (g : ColourCap)
    (force : forcesHub m w (numbered u) g)
    (upper : ∀ x : Members 6 m, ∀ y ∈ options free 0,
      let c := field 251 x.val
      spreadBound w c (LowSigned.orientation (key64 (model.row (signBits c hub))).val ^^^ y)
        ≤ g (signBits c) (signBits y (numbered u))) : touchesHub i j (numbered u) := by
  let v := numbered u
  let b := model.offset 0 v
  let slope := model.offset 1 v + b
  let D : Observations n →ₗ[Bit] Bit :=
    (LinearMap.proj (i v) : Observations n →ₗ[Bit] Bit) + LinearMap.proj (i hub) +
      slope • ((LinearMap.proj hub : (Point → Bit) →ₗ[Bit] Bit).comp (cutMap i j))
  apply cap_incidence rep chart rank high w pos v g force D b
  · intro X h
    change X (i v)+X (i hub)+slope*cutMap i j X hub = _
    rw [h,mul_zero,add_zero]
  intro X
  obtain ⟨x,hx⟩ := (cuts rep chart rank).surjective
    ⟨cutMap i j X,LinearMap.mem_range_self _ X⟩
  have cut : signBits (field 251 x.val) = cutMap i j X := by
    rw [field_read]
    exact congrArg Subtype.val hx
  obtain ⟨y,mem,sign,score⟩ := model.realizes X _ cut
  have bound := upper x y mem
  dsimp only at bound
  rw [←score w,sign u hu,cut] at bound
  have off (h : Bit) : model.offset h v = slope*h+b := by
    rcases (by decide : ∀ a : Bit, a=0 ∨ a=1) h with rfl | rfl
    · rw [mul_zero,zero_add]
    · rw [mul_one]
      unfold slope
      rw [add_assoc,show b+b=0 from (by decide : ∀ a : Bit, a+a=0) _,add_zero]
  change _ ≤ g _ (X (i v)+model.offset _ v+X (i hub)) at bound
  rw [off] at bound
  change _ ≤ g _ (X (i v)+X (i hub)+slope*cutMap i j X hub+b)
  convert bound using 2
  abel

end Levine.RankSixSigned
