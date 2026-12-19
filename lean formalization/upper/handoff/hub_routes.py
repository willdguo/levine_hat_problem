"""Propose two orientation sums and the remaining transports on chart 251.

Lean checks each cut label, each bound on a sum, and the shift induced
by the first hub star. Every unpaid layout needs a relabeling into a
checked terminal. The Python scores only guide the generation.
"""
import sys
from pathlib import Path

import numpy as np
import rank6_signed_data as data
from fixed_signed import stabilizer, locations, move, rot
from hub_patterns import data as hub_data
from rank6_pages import bank_indices
from rank6_colours import words, NORMALS, packed


def layouts(d):
    _, leaves, choices = hub_data(d)
    return [(v, v^32765, *leaves) for v in choices]


def module(dest, name, imports, body):
    text = ''.join(f'import Levine.{m}\n' for m in imports)
    text += """
namespace Levine.RankSixSigned.HubRoutes
open FixedSpaces
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 16384
set_option Elab.async false

""" + body + "\nend Levine.RankSixSigned.HubRoutes\n"
    (dest/(name+'.lean')).write_text(text)


def widths(cuts):
    dist = np.array([x.bit_count() for x in range(32768)])
    chars = np.array(data.orients)[None,:,None] ^ np.array(data.characters)[None,None,:]
    values = []
    for i in range(0,1024,32):
        scores = dist[cuts[i:i+32,None,None] & chars]
        values.extend(scores.max(2) - scores.min(2))
    return np.array(values)


def sums(cuts, scores, d):
    mask = np.array([(x&d).bit_count()%2 == 0 for x in range(1024)])
    return (scores[mask & (cuts&2 == 0)].sum(0),
            scores[mask & (cuts&2 == 2)].sum(0), 6*int(sum(mask)))


def generate(dest):
    dest.mkdir(exist_ok=True)
    cuts = np.array(words())
    table = widths(cuts)
    ids = bank_indices()
    tags = packed([ids[int(x)] for x in cuts], 12)
    body = f"""private def tags : Nat := {tags}

def profiles : HubTotals.Bank :=
  fun x => bank ((tags >>> (12*x.val)) % 4096)

theorem labels : HubTotals.labelsOK profiles = true := by kernel_check_true
"""
    module(dest,'HubBank',['RankSixSigned.Bank','RankSixSigned.HubTotals'],body)
    group = stabilizer(6,251)
    published = {tuple(sorted(s)):(k,s) for k,(_,s) in enumerate(data.targets,443)}
    terminals = []
    links = {}
    for d in NORMALS:
        left,right,limit = sums(cuts,table,d)
        body = f"""open GradientPacked GradientPackedTable

def left{d} : Planes := {data.pl(left.tolist())}
def right{d} : Planes := {data.pl(right.tolist())}

theorem leftBound{d} :
    leTables (HubTotals.subtotal profiles (hubMask {d}) false) left{d} = true := by
  kernel_check_true

theorem rightBound{d} :
    leTables (HubTotals.subtotal profiles (hubMask {d}) true) right{d} = true := by
  kernel_check_true

theorem size{d} : 6 * pop (hubMask {d}) = {limit} := by decide +kernel

def skip{d} := HubTotals.paid left{d} right{d} {limit}
"""
        module(dest,f'HubSums{d}',['RankSixSigned.HubBank','RankSixSigned.HubDispatch'],body)
        links[d] = []
        for stars in layouts(d):
            shift = data.key[32767^stars[0]]
            if max(left + right[np.arange(1024)^shift]) <= limit:
                links[d].append('default')
                continue
            images = move(stars,group)
            j = next(j for j,v in enumerate(np.sort(images,axis=1).tolist())
                     if tuple(v) in published)
            k,names = published[tuple(sorted(images[j].tolist()))]
            if k not in terminals:
                terminals.append(k)
            turns = rot[group[j]]
            loc = locations(images[j].tolist(),names)
            links[d].append(f'⟨{terminals.index(k)}, {turns}, {hex(loc)}⟩')
        print(d, len(links[d]), len(links[d])-links[d].count('default'),flush=True)
    body = 'open private ' + ' '.join(f'terminal{j}' for j in terminals)
    body += ' from Levine.RankSixSigned.PositiveLayouts\n\n'
    for j in terminals:
        body += f"""private def published{j} : Destination :=
  ⟨terminal{j}.stars, fun {{_}} move {{_ _ _}} carry f high => terminal{j}.listed move carry f high⟩

"""
    names = [f'published{j}' for j in terminals]
    body += 'private def records : Array Destination := #[' + ', '.join(names) + ']\n\n'
    body += f'def lookup (q : Nat) := records[q]?.getD {names[0]}\n'
    module(dest,'HubIndex',['RankSixSigned.PositiveLayouts','RankSixSigned.HubDispatch'],body)
    for d,rows in links.items():
        body = 'private def links : Array Route := #[\n  ' + ',\n  '.join(
            ', '.join(rows[i:i+8]) for i in range(0,len(rows),8)) + ']\n\n'
        body += f"""theorem routes{d} : valid {d} skip{d} links lookup = true := by kernel_check_true

theorem ready{d} : Covered {d} skip{d} :=
  covered_of_valid {d} skip{d} links lookup routes{d}
"""
        module(dest,f'HubList{d}',['RankSixSigned.HubIndex',f'RankSixSigned.HubSums{d}'],body)


if __name__ == '__main__':
    generate(Path(sys.argv[1]) if len(sys.argv)>1 else data.out)
