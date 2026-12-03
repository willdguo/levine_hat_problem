"""Assemble the finite price proof from the original integer and endpoint certificates.

The generated Lean sources split independent diagrams so that their kernels can
be checked and restarted individually. No truth value from Python enters a theorem.
"""
from pathlib import Path
import re
from replay import root, source, current, imports

base = root / 'Levine'
prefix = 'Levine.BookPairProgress'

def module(path):
    return '.'.join(path.relative_to(root).with_suffix('').parts)

def store(name,body):
    path=source(name)
    path.parent.mkdir(exist_ok=True,parents=True)
    if not path.is_file() or path.read_text()!=body:
        path.write_text(body)

def index(directory, pattern):
    results={}
    for f in sorted((base/directory).glob('*.lean')):
        owner=module(f)
        for item in re.findall(pattern,f.read_text(),re.M):
            if item not in results or current(owner):
                results[item]=owner
    return results

checked_structure=index('BookPairPriceChecks',r'^theorem covered(\d+)\b')
checked_numbers=index('BookPairPriceArithmetic',r'^theorem numeric(\d+)\b')
checked_batches=index('BookPairInteger',r'^theorem (batch\d+_\d+)\b')
models=index('BookPairClassModels',r'^theorem (verified\d+)\b')
ledger=index('BookPairPriceData',r'^def ledger(\d+) : PriceSearch\.PriceLedger where')

def list_literal(name, path):
    match=re.search(r'\bdef '+name+r'\b[^\n]*? :=\s*\[([^\]]*)\]',path.read_text())
    if not match:raise ValueError(f'Missing list {name} in {path}')
    return list(map(int,re.findall(r'\d+',match[1])))

def numbers(j):
    code=f'{j:04}';owner=checked_numbers[code]
    if current(owner) or all(current(dep)for dep in imports(owner)):
        return owner,f'PriceArithmetic.numeric{code}'
    if j in {1,4,2922,8131,8227}:
        reduced=f'{prefix}.Orbits.Row{code}.Complete'
        if source(reduced).is_file():
            return reduced,f'Orbit{code}.numeric{code}'
    text=source(owner).read_text()
    for section in text.split('namespace Levine.BookPair.PriceArithmetic')[1:]:
        body=section.split('end Levine.BookPair.PriceArithmetic')[0]
        if f'theorem numeric{code} ' not in body:continue
        terms=list(re.finditer(r'^(?:private )?theorem (?:bledger|core|numeric|windows)(\d+)(?:_\d+)?\b',body,re.M))
        body=body[:terms[0].start()]+''.join(
            body[item.start():terms[k+1].start() if k+1<len(terms) else len(body)]
            for k,item in enumerate(terms) if int(item[1])==j)
        header={'Levine.BookPairCatalogue','Levine.BookPairMachineSound','Levine.BookPairProjectedSound',ledger[code]}
        header.update(checked_batches[t] for t in re.findall(r'IntegerChecks\.(batch\d+_\d+)',body))
        header.update(models[t] for t in re.findall(r'ClassModels\.(verified\d+)',body))
        header.update(m for m in imports(owner) if 'BookPairNumbers.' in m)
        replacement=f'{prefix}.Numbers.Row{code}'
        store(replacement,''.join('import '+m+'\n' for m in sorted(header))+
              '\nnamespace Levine.BookPair.Verified.Numeric\n'+body+'end Levine.BookPair.Verified.Numeric\n')
        return replacement,f'Numeric.numeric{code}'
    raise ValueError(f'Cannot find the numerical certificate for row {j}')

def structure(j):
    code=f'{j:04}';owner=checked_structure[code];path=source(owner);body=path.read_text()
    if current(owner):return owner,f'PriceChecks.covered{code}'
    # Preserve the original proof block and its supporting theorems. Modules
    # that merely reexport other rows of the same group are unnecessary here.
    imports_=[m for m in imports(owner) if not m.startswith('Levine.BookPairPriceChecks.')
              and ('BookPairPriceCheckParts.' not in m or f'Row{code}_' in m)]
    start=re.search(r'^private theorem ordered_0_'+code+r'\b',body,re.M)
    if not start:return owner,f'PriceChecks.covered{code}'
    target=re.search(r'^theorem covered'+code+r'\b[^\n]*\n(?:  [^\n]+\n)+',body[start.start():],re.M)
    if not target:raise ValueError(f'Cannot find the endpoint certificate for row {j}')
    chunk=body[start.start():start.start()+target.end()]
    if 'end Levine.BookPair.PriceChecks' in chunk or 'namespace Levine.' in chunk:
        return owner,f'PriceChecks.covered{code}'
    # The named Subtrees are shared with the corresponding endpoint search.
    sections=re.findall(r'namespace Levine\.BookPair\.PriceChecks\.Subtrees\s*\n(.*?)\nend Levine\.BookPair\.PriceChecks\.Subtrees',body,re.S)
    local=[sec for sec in sections if re.search(r'^(?:private )?(?:def|theorem) (?:state|verified)'+code+r'_',sec,re.M)]
    preface=''
    if local:
        for sec in local:
            preface+='namespace Levine.BookPair.Verified.Endpoints.Subtrees\n'+sec+'\nend Levine.BookPair.Verified.Endpoints.Subtrees\n\n'
    else:
        chunk=chunk.replace('Subtrees.','PriceChecks.Subtrees.')
    owner=f'{prefix}.EndpointRows.Row{code}'
    header=''.join('import '+m+'\n' for m in sorted(set(imports_)))
    out=header+'\n'+preface+'''\nnamespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

'''+chunk+'\nend Levine.BookPair.Verified.Endpoints\n'
    store(owner,out)
    return owner,f'Endpoints.covered{code}'

def make():
    remaining=set(list_literal('remainingRows',base/'RegularBookProgress.lean'))
    remaining.difference_update(list_literal('additionalPrices',base/'BookPairProgress/AdditionalCertificates.lean'))
    remaining.difference_update(list_literal('equivalentRows',base/'BookPairProgress/RemainingPrices.lean'))
    for k in [0,1]:
        remaining.difference_update(list_literal('rows',base/f'BookPairProgress/EndpointGroup{k}.lean'))
    assert len(remaining)==86
    first=[]
    named=[]
    for k in [2,3,4,5]:
        m=f'{prefix}.EndpointGroup{k}'
        first.extend(list_literal('rows',source(m)))
        named.append((m,f'EndpointGroup{k}.rows',f'EndpointGroup{k}.prices'))
    records=[]
    for j in sorted(remaining-set(first)):
        level,proof=structure(j);num,value=numbers(j);code=f'{j:04}'
        m=f'{prefix}.Settled.Row{code}';hdr=''.join('import '+v+'\n' for v in sorted({
            'Levine.BookPairPriceProgramSound',level,num,'Levine.BookPairProgress.Lists'}))
        out=hdr+f'''
namespace Levine.BookPair.Verified

theorem row{code}_priced : (catalogue {j}).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger{code} (catalogue {j}) (by decide +kernel)
    {proof} {value}

end Levine.BookPair.Verified
'''
        store(m,out)
        records.append((j,m,level,num))
    chunks=[]
    for i in range(0,len(records),12):
        group=records[i:i+12];m=f'{prefix}.Settled.Group{i//12}';ns=f'SettledGroup{i//12}'
        rows=[v[0] for v in group]
        # These short physical implications share the same mathematical imports.
        # Present their proof terms to one kernel rather than starting a fresh
        # process for each diagram after its two substantial certificates finish.
        standalone=[source(v[1]).read_text()for v in group]
        dependencies=sorted({imp for item in standalone for imp in re.findall(r'^import (\S+)$',item,re.M)})
        body=''.join('import '+imp+'\n'for imp in dependencies)+f'\nnamespace Levine.BookPair.Verified.{ns}\n\n'
        for item in standalone:
            lemma=item.split('namespace Levine.BookPair.Verified\n',1)[1].split('end Levine.BookPair.Verified',1)[0].strip()
            body+='private '+lemma+'\n\n'
        body+='def rows : List (Fin 8371) := ['+','.join(map(str,rows))+']\n\n'
        body+='theorem prices : AllPriced rows :=\n  ⟨'+', '.join(f'row{j:04}_priced'for j in rows)+', True.intro⟩\n\n'
        body+=f'end Levine.BookPair.Verified.{ns}\n'
        store(m,body);chunks.append((m,ns+'.rows',ns+'.prices'))
    blocks=named+chunks
    header='import Levine.BookPairProgress.CurrentCases\nimport Levine.BookPairProgress.CompletedPlacements\n'+''.join('import '+x[0]+'\n'for x in blocks)
    body=header+'''
/-! The two finite certificates have complementary roles. Every simultaneous
placement has a chart in the joint catalogue, and all positive entries of
that catalogue admit a budget for arbitrary physical endpoints. -/
namespace Levine.BookPair.Verified
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def lastRows := '''+' ++ '.join(x[1]for x in blocks)+'''
private theorem lastPaid : AllPriced lastRows :=
  '''+('('*(len(blocks)-1))+blocks[0][2]+''.join('.append '+x[2]+')'for x in blocks[1:])+'''

private theorem finalEntries (j : Fin 8371) (h : j ∈ currentDiagrams) : j ∈ lastRows := by
  exact of_decide_eq_true (List.all_eq_true.mp
    (show currentDiagrams.all (fun k => decide (k ∈ lastRows)) = true by decide +kernel) _ h)

/-- Every normalized regular-book diagram has low baseline or is priced for
all directed arrow choices, including arrows that use fresh hats. -/
theorem all_regular_diagrams (j : Fin 8371) : (catalogue j).Low ∨ (catalogue j).Priced := by
  by_cases h : j ∈ currentDiagrams
  · exact Or.inr (lastPaid.atIndex j (finalEntries j h))
  · exact catalogue_outside_current j h

/-- Uniform price for every pair among the six regular books. -/
theorem regular_distinct_pairs : CorePrices.DistinctPairChecks (fun k => 4 ≤ k.val) :=
  distinct_pairs_of_catalogue regular_placement_coverage all_regular_diagrams

end Levine.BookPair.Verified
'''
    store('Levine.BookPairProgress.Complete',body)
    return records

if __name__=='__main__':
    print(len(make()),'individual price proofs plus four endpoint groups')
