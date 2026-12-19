import Levine.BookPairSymmetrySplit

/-! Two ordered prefixes can describe the same physical placements
even when their slots were visited in different orders. -/
namespace Levine.BookPair.PriceSearch.Symmetry.Receipt

theorem movePerm {D : Diagram} {L : PriceLedger} {data : Array ℕ} {m : ℕ}
    {xs ys : List Program.Edge} (a : {a : Action D // a.check = true}) (h : D.count ≤ m)
    (perm : ((xs.map numericEdge).map (image a.val a.val.hats)).Perm (ys.map numericEdge))
    (paid : Receipt D L data m ys) : Receipt D L data m xs := by
  let zs := (xs.map numericEdge).map (image a.val a.val.hats)
  have same : (zs.map encodeEdge).map numericEdge = zs := by
    rw [List.map_map, show numericEdge ∘ encodeEdge = id by rfl, List.map_id]
  refine Receipt.move a h same.symm ?_
  intro ready
  rw [same]
  intro n c e ed different loc
  exact paid ready n c e ed different ⟨loc.1,fun t ht => loc.2 t (perm.mem_iff.mpr ht)⟩

end Levine.BookPair.PriceSearch.Symmetry.Receipt
