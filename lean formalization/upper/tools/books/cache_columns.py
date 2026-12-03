"""Materialize and verify the recurring packed Walsh columns once per dimension."""
import argparse
from assemble import store

prefix='Levine.BookPairProgress.ColumnTables'

def table(m):
    mod=f'{prefix}.Dim{m:02}'
    body='import Levine.BookPairProgress.TicketCache\nimport Levine.BookPairNumerals\n\n'
    body+=f'namespace Levine.BookPair.TicketCache.Dim{m:02}\nset_option maxRecDepth 65536\nset_option maxHeartbeats 0\nset_option Elab.async false\n\n'
    for u in range(8):
        cells=[f'book_int% Projected.column 16 (Projected.maskSign 0 {u}) {m} {j}'for j in range(m)]
        body+=f'private def row{u} : Array Int := #[\n  '+',\n  '.join(cells)+']\n'
    body+='private def rows : Array (Array Int) := #['+','.join(f'row{u}'for u in range(8))+']\n\n'
    body+=f'''def columns : Columns where
  offset := book_int% (262144*(Projected.flat {m}:Int))
  high := book_nat% Projected.hi {m}
  wordMask := book_nat% (1048575*Projected.sparseUnit 16 {m})
  column := fun u j=>(rows[u.val]?.getD #[])[j]?.getD 0

private theorem at_zero (u : Fin 8) (j : Fin {m}) : columns.column u j.val=
    Projected.column 16 (Projected.maskSign 0 u) {m} j.val :=
  (by decide +kernel : ∀ (s : Fin 8) (i : Fin {m}),
    columns.column s i.val=Projected.column 16 (Projected.maskSign 0 s) {m} i.val) u j

theorem valid (a : Fin 3) : Valid a {m} columns := by
  refine ⟨rfl,rfl,rfl,?_⟩
  intro u j
  change columns.column u j.val=Projected.column 16 (Projected.maskSign a u) {m} j.val
  rw [mask_axis]
  exact at_zero u j

end Levine.BookPair.TicketCache.Dim{m:02}
'''
    store(mod,body)

def selection(dims):
    mod=prefix+'.Selection'
    body=''.join(f'import {prefix}.Dim{x:02}\n'for x in dims)
    body+='\nnamespace Levine.BookPair.TicketCache\n\ndef tables (a : Fin 3) (m : Nat) : Columns :=\n'
    for x in dims:body+=f'  if m={x} then Dim{x:02}.columns else\n'
    body+='  ordinary a m\n\ntheorem valid_tables (a : Fin 3) (m : Nat) : Valid a m (tables a m) := by\n  unfold tables\n'
    for x in dims:
        body+=f'  split\n  · rename_i h\n    subst m\n    exact Dim{x:02}.valid a\n'
    body+='  exact valid_ordinary a m\n\nend Levine.BookPair.TicketCache\n'
    store(mod,body)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('dimensions',type=int,nargs='+')
    args=parser.parse_args()
    dims=sorted(set(args.dimensions))
    for m in dims:table(m)
    selection(dims)
