from pathlib import Path
import subprocess
import native
HERE=Path(__file__).resolve().parent
def build(work):
    work.mkdir(exist_ok=True,parents=True)
    src=native.source('catalogue_covers.cpp').decode()
    for a,b in native.EDITS['catalogue_covers']:
        assert src.count(a)==1;src=src.replace(a,b)
    a=src.index('    uint64_t surviving_orientations(');b=src.index('\n};',a)
    cpp=src[:a]+(HERE/'fast_physical.inc').read_text()+src[b:]
    cpp=cpp.replace('        Covers result(space, walsh);','        walsh.prepare(space);\n        Covers result(space, walsh);')
    out=work/'rank6_physical.cpp';out.write_text(cpp);subprocess.run(['c++','-std=c++17','-O3',str(out),'-o',str(work/'rank6_physical')],check=True)
if __name__=='__main__':build(Path('/private/tmp/levine-fast-physical-1201'))
