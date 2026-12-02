import Levine.TrianglePriceErrors

namespace Levine.Triangle.Price

open Terminal Triangle FiniteGame Anchor CutSpace QuotientBridge Finset
open scoped BigOperators Classical

def arc : Terminal.Slot → Option (Fin 3 × Fin 3) :=
  ![some (0,1),some (0,1),none,some (0,1),none,none,some (0,1),some (1,2),
    some (0,2),some (0,2),some (1,2),some (0,2),some (1,2),some (1,2),some (0,2)]

private def arcsOK (r : Roster.Record) : Bool :=
  (List.finRange 15).all fun v => match arc v with
    | none => true
    | some (i,j) => Roster.ends r (v.val+1) == [r.heads i, r.heads j]

private theorem all_arcs : Roster.records.all arcsOK = true := by rfl

theorem at_arc {r : Roster.Record} (hr : r ∈ Roster.records) (G : Graph r) (v : Terminal.Slot)
    {a b : Fin 3} (h : arc v = some (a,b)) : G.edge v = (G.heads a,G.heads b) := by
  have h₀ := List.all_eq_true.mp all_arcs r hr
  have h₁ := List.all_eq_true.mp h₀ v (List.mem_finRange v)
  simp only [h, beq_iff_eq] at h₁
  rw [G.edges_eq, ← G.heads_eq, ← G.heads_eq] at h₁
  simp only [List.cons.injEq, and_true] at h₁
  exact Prod.ext (Fin.ext h₁.1) (Fin.ext h₁.2)

def normal (s : Terminal.Slot) : Fin 16 := ⟨s.val+1,by omega⟩

private def onOld (s : Terminal.Slot) (x : Word 3) (r : Fin 16) : ℤ :=
  ∑ v : Terminal.Slot, if SevenHat.inside s v then
    match arc v with
    | none => 0
    | some (i,j) => Local.diff x i j * Terminal.phase r v
  else 0

private theorem only_arcs : ∀ s : Terminal.Slot, normal s ∉ shifts → ∀ v : Terminal.Slot,
    SevenHat.inside s v = true → ∃ a b : Fin 3, arc v = some (a,b) := by decide

private theorem ideal_sum : ∀ s : Terminal.Slot, normal s ∉ shifts →
    (∑ x : Word 3, onOld s x (Local.target x)) = 32 := by decide

private theorem ideal_loss : ∀ s : Terminal.Slot, normal s ∉ shifts → ∀ (x : Word 3) (r : Fin 16),
    onOld s x (Local.target x) ≤ onOld s x r + Bonus.primary.charge x r := by decide

private theorem actual_row {row : Roster.Record} (hr : row ∈ Roster.records) (G : Graph row)
    {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (e : Fin G.n ↪ Fin n) (he : G.placement e i j)
    (s : Terminal.Slot) (hs : normal s ∉ shifts) :
    GraphRelabel.rowSum i j f (numbered s) =
      ∑ x : Word n, onOld s (hats (e ∘ G.heads) x) (SevenPhysical.label (f x)) := by
  have hc : ∀ a v : Terminal.Slot, SevenHat.inside a v = member (numbered a).1 (numbered v) := by decide
  unfold GraphRelabel.rowSum
  rw [← numbered.sum_comp (fun v => if member (numbered s).1 v then ∑ x, value i j f x v else 0)]
  simp only [← hc, onOld]
  rw [sum_comm (f := fun (x : Word n) (v : Terminal.Slot) => _)]
  apply sum_congr rfl
  intro v _
  cases h : SevenHat.inside s v with
  | false => simp
  | true =>
    obtain ⟨a,b,hab⟩ := only_arcs s hs v h
    have hp := at_arc hr G v hab
    simp only [if_true, hab]
    apply sum_congr rfl
    intro x _
    simp only [value, Terminal.phase, SevenPhysical.label_sign, Local.diff, hats, Function.comp_apply,
      (he v).1, (he v).2, hp]

/-- If the old exterior consisted only of repeated arcs, its win
score would exceed 17/5. A minimizing exterior of a high triangle
therefore has one of the twelve normals with a secondary price. -/
theorem Record.admissible (c : Record) (hc : c.row ∈ Roster.records)
    {n : ℕ} (B : ℝ) (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hrows : GraphRelabel.Bounds B i j f) (e : Fin c.graph.n ↪ Fin n) (he : c.graph.placement e i j)
    (s : Terminal.Slot) (hmin : GraphRelabel.rowMean i j f (numbered s) = B) (hh : 16/5 < B) :
    normal s ∈ shifts := by
  by_contra hs
  let H := hats (e ∘ c.graph.heads)
  let R := fun x => SevenPhysical.label (f x)
  let N := (wordCount n : ℝ)
  let F : ℤ := ∑ x : Word n, Bonus.primary.charge (H x) (R x)
  let A : ℤ := ∑ x : Word n, onOld s (H x) (R x)
  have hp := c.primary.of_rows B i j f hrows e he
  have hw : c.primary.m.normalWeight = 12 := c.primary.ratio
  rw [hw] at hp
  change (12:ℝ)*B + (F:ℝ)/N ≤ 12*((c.kind.num : ℝ)/c.kind.den) at hp
  have hcap : (c.kind.num : ℝ)/c.kind.den ≤ 13/4 := by
    rcases ck : c.kind with _|_|_ <;> norm_num [ck,Limit.num,Limit.den]
  have hf : (F:ℝ)/N < 3/5 := by linarith
  let heads : Fin 3 ↪ Fin n := (⟨c.graph.heads,c.graph.distinct⟩ : Fin 3 ↪ Fin c.graph.n).trans e
  have hsum := head_sum heads (fun x => onOld s x (Local.target x))
  rw [ideal_sum s hs] at hsum
  have hl := sum_le_sum (s := (univ : Finset (Word n)))
    (fun x _ => ideal_loss s hs (H x) (R x))
  rw [sum_add_distrib] at hl
  change _ ≤ A + F at hl
  have hi : 4 * (wordCount n : ℤ) ≤ A + F := by
    change 8*(∑ x, onOld s (H x) (Local.target (H x))) = (wordCount n : ℤ)*32 at hsum
    linarith
  have hN : 0 < N := wordCount_pos n
  have hz : (4:ℝ)*N ≤ (A : ℝ)+(F : ℝ) := by
    dsimp only [N]
    exact_mod_cast hi
  have hav : (4:ℝ) ≤ (A:ℝ)/N + (F:ℝ)/N := by rw [← add_div, le_div_iff₀ hN]; exact hz
  have ha : (A:ℝ)/N = B := by
    simpa only [GraphRelabel.rowMean, actual_row hc c.graph i j f e he s hs] using hmin
  have hF : 0 ≤ F := sum_nonneg (fun x _ => by
    change 0 ≤ (if _ then 0 else (16:ℤ))
    split <;> decide)
  have hFn : 0 ≤ (F:ℝ)/N := div_nonneg (by exact_mod_cast hF) hN.le
  linarith

end Levine.Triangle.Price
