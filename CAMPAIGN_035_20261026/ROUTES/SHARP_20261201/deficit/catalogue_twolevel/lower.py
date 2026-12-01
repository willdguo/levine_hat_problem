"""Materialize the native catalogue comparisons at L=108511/33600."""
from pathlib import Path
from fractions import Fraction as F
import subprocess
import sys

PATH='research_checkpoints/levine_v2/physical_extensions_20261128/sources_by_packet/Levine_physical_extensions_v1/experiments'
PIN='5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4'
L=F(108511,33600)
recipes={
'catalogue_quotients': [('271, cutoff_denominator = 80','30369, cutoff_denominator = 8960')],
'catalogue_graphs': [
('1938 * count / 320','108511LL * count / 17920'),
('100 * aggregate <= 646 * mix.mass * count','16800 * (__int128)aggregate <= 108511 * (__int128)mix.mass * count'),
('160 * dist < 542 * (1 << m)','8960LL * dist < 30369LL * (1 << m)'),
('320 * sum <= 1938 * sz','17920LL * sum <= 108511LL * sz'),
('100 * x <= 646 * sz','16800LL * x <= 108511LL * sz'),
('160 * w < 542 * (1 << r)','8960LL * w < 30369LL * (1 << r)')],
'catalogue_gradients': [
('id != 10445 || total_tested != 7216891','id != 10445'),
('(1938*size)/320','(108511LL*size)/17920'),
('200*total<=646*size','33600LL*total<=108511LL*size'),
('320*total <= 1938*size','17920LL*total <= 108511LL*size'),
('100*(total+extra)<=646*size','16800LL*(total+extra)<=108511LL*size'),
('100*sum <= 646*size','16800LL*sum <= 108511LL*size'),
('160*((total_weight<<intersection_rank)+extra_cost)>=542*(1<<m)','8960LL*((total_weight<<intersection_rank)+extra_cost)>=30369LL*(1<<m)'),
('160 * lower < 542 * (1 << m)','8960LL * lower < 30369LL * (1 << m)')],
'catalogue_covers':[('160 * sum > 969 * half','17920ULL * sum > 108511ULL * half')]
}
def prepare(directory):
    assert F(15,8)*L==F(108511,17920)
    assert 2*L==F(108511,16800)
    assert F(31,2)-F(15,4)*L==F(30369,8960)
    for name,edits in recipes.items():
        path=f'{PATH}/{name}.cpp'
        data=subprocess.check_output(['git','show',f'{PIN}:{path}'],text=True)
        for old,new in edits:
            assert old in data,old
            data=data.replace(old,new)
        dst=directory/(name+'.cpp')
        dst.write_text(data)
        subprocess.run(['c++','-O3','-std=c++17',str(dst),'-o',str(directory/name)],check=True)
    for name in ('catalogue_reference/raw_weights.txt','catalogue_reference/verify_shapes.py','catalogue_reference/oriented_shapes.json','catalogue_prices.json','verify_catalogue.py'):
        dst=directory/name
        dst.parent.mkdir(parents=True,exist_ok=True)
        dst.write_bytes(subprocess.check_output(['git','show',f'{PIN}:{PATH}/{name}']))
if __name__=='__main__':
    prepare(Path(sys.argv[1]).resolve())
