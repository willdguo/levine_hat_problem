"""Materialize the native catalogue comparisons at L=1447/448."""
from pathlib import Path
from fractions import Fraction as F
import subprocess
import sys

PATH='research_checkpoints/levine_v2/physical_extensions_20261128/sources_by_packet/Levine_physical_extensions_v1/experiments'
PIN='5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4'
L=F(1447,448)
recipes={
'catalogue_quotients': [('271, cutoff_denominator = 80','6071, cutoff_denominator = 1792')],
'catalogue_graphs': [
('1938 * count / 320','21705LL * count / 3584'),
('100 * aggregate <= 646 * mix.mass * count','224 * (__int128)aggregate <= 1447 * (__int128)mix.mass * count'),
('160 * dist < 542 * (1 << m)','1792LL * dist < 6071LL * (1 << m)'),
('320 * sum <= 1938 * sz','3584LL * sum <= 21705LL * sz'),
('100 * x <= 646 * sz','224LL * x <= 1447LL * sz'),
('160 * w < 542 * (1 << r)','1792LL * w < 6071LL * (1 << r)')],
'catalogue_gradients': [
('total_tested != 7216891','total_tested != 7216971'),
('(1938*size)/320','(21705LL*size)/3584'),
('200*total<=646*size','448LL*total<=1447LL*size'),
('320*total <= 1938*size','3584LL*total <= 21705LL*size'),
('100*(total+extra)<=646*size','224LL*(total+extra)<=1447LL*size'),
('100*sum <= 646*size','224LL*sum <= 1447LL*size'),
('160*((total_weight<<intersection_rank)+extra_cost)>=542*(1<<m)','1792LL*((total_weight<<intersection_rank)+extra_cost)>=6071LL*(1<<m)'),
('160 * lower < 542 * (1 << m)','1792LL * lower < 6071LL * (1 << m)')],
'catalogue_covers':[('160 * sum > 969 * half','3584ULL * sum > 21705ULL * half')]
}
def prepare(directory):
    assert F(15,8)*L==F(21705,3584)
    assert 2*L==F(1447,224)
    assert F(31,2)-F(15,4)*L==F(6071,1792)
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
