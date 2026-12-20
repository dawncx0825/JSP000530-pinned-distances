"""Exact checks of the direction inequality, its charges and two-axis examples."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import comb, gcd

def norm(p):
    x, y = p
    return x*x + y*y

def dist(p, q):
    return norm((p[0]-q[0], p[1]-q[1]))

def cyclic(a, b, c, d):
    rows = [(x-a[0], y-a[1], norm((x,y))-norm(a)) for x,y in (b,c,d)]
    (u,v,w),(i,j,k),(x,y,z) = rows
    det = u*(j*z-k*y)-v*(i*z-k*x)+w*(i*y-j*x)
    return det == 0 and any(r*s != t*q for (r,t,_),(q,s,_) in combinations(rows,2))

def normal(a,b,c=0):
    g = gcd(gcd(a,b),c)
    if a < 0 or (a == 0 and b < 0):
        g = -g
    return a//g,b//g,c//g

def size(P,L):
    a,b,c = L
    return sum(a*x+b*y == c for x,y in P)

def verify(P):
    n = len(P)
    lines, axes, dirs = set(), defaultdict(list), Counter()
    for p,q in combinations(P,2):
        x,y = p
        u,v = q
        a,b = u-x,v-y
        L = normal(-b,a,a*y-b*x)
        lines.add(L)
        dirs[normal(a,b)] += 1
        axes[normal(2*a,2*b,norm(q)-norm(p))].append((p,q,L))
    H = sum(comb(size(P,L),3) for L in lines)
    B = sum(max(0,k-dirs[normal(-y,x)]) for (x,y,_),k in dirs.items())
    counts = Counter()
    F = 0
    for p in P:
        radii = Counter(dist(p,q) for q in P if q != p)
        h = Counter(radii.values())
        assert max(h) <= 3 and 3*len(radii) == n-1+2*h[1]+h[2]
        counts.update(h)
        F = max(F,len(radii))
    pair_charges = Counter()
    delta = T = miss = axis_charges = 0
    for L, edges in axes.items():
        a,b = size(P,L),len(edges)
        assert len({M for _,_,M in edges}) == 1
        assert len({p for e in edges for p in e[:2]}) == 2*b
        M = edges[0][2]
        pair_charges[M] += comb(b,2)
        x = max(a-1,0)
        miss += b-min(x,b)
        axis_charges += comb(x,2)
        assert (a-1)*b-min(x,b) <= comb(x,2)+comb(b,2)
        T += a*b
        delta += (2-a)*b
    for M in lines:
        m = size(P,M)
        assert pair_charges[M] <= comb(m-1,3)
        assert F >= m-1
    assert T == counts[2]+3*counts[3]
    assert delta == n*(n-1)-T == counts[1]+counts[2]
    assert B <= miss <= delta + axis_charges + sum(pair_charges.values()) <= delta+H
    return H,B,delta,F

def grid(w,h):
    pts = list(product(range(w),range(h)))
    bad = [set(t) for t in combinations(pts,4) if cyclic(*t)]
    sizes, general = Counter(), 0
    for n in range(3,len(pts)+1):
        for p in combinations(pts,n):
            if any(t.issubset(p) for t in bad):
                continue
            H,B,d,F = verify(p)
            general += H == 0
            sizes[n] += 1
    print(w,h,'admissible',sum(sizes.values()),'general',general,'by size',dict(sizes))
    return sum(sizes.values()),general

def examples():
    assert cyclic((0,0),(0,1),(1,1),(1,0))
    assert not cyclic((0,0),(1,0),(2,0),(3,0))
    # Two pairs on one bisector, three pins on it. Its contribution to delta is negative.
    P = [(-3,0),(-1,0),(1,0),(3,0),(0,2),(0,4),(0,6)]
    assert not any(cyclic(*q) for q in combinations(P,4))
    assert size(P,(1,0,0)) == 3
    print('degenerate example H B delta F', verify(P))
    # Same multiplicity and different carriers force concyclicity.
    assert cyclic((-3,0),(3,0),(-2,1),(2,1))
    for n in range(1,129):
        a,b = (n+1)//2,n//2
        X = [s*2*i for i in range(1,a+1) for s in (1,-1)][:a]
        Y = [s*(2*i-1) for i in range(1,b+1) for s in (1,-1)][:b]
        assert {x*y for x,y in combinations(X,2)}.isdisjoint(
            {x*y for x,y in combinations(Y,2)})
        Q = [(x,0) for x in X]+[(0,y) for y in Y]
        assert len(set(Q)) == n
        f = max(len({dist(p,q) for q in Q if q != p}) for p in Q)
        assert 4*f < 3*n and f == (3*n-1)//4
    print('parity axes n=1..128 passed')

if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    examples()
    assert grid(4,3) == (1165,576)
    grid(4,4)
