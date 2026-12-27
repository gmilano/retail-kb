import importlib.util, pathlib, sys
s=importlib.util.spec_from_file_location('g', pathlib.Path(__file__).resolve().parent.parent/'p65-right-to-repair'/'grant_fingerprint.py')
g=importlib.util.module_from_spec(s); s.loader.exec_module(g)
fp,n,_=g.normalise(pathlib.Path(sys.argv[1]).read_bytes())
print(n, fp)
