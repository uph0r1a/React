#!/usr/bin/env python3
"""Print server/jobhot.sql to stdout with the known `jobs` seed defect repaired (TODO.md NEW-97 / NEW-110).

Rows 4-10 of the `INSERT INTO jobs` statement supply 24 values for 25 columns: one NULL is missing before
`company_description`. This inserts it. If the SQL file is fixed upstream the script is a pass-through.
Usage: python3 scripts/fix-seed.py server/jobhot.sql | mariadb -uroot --default-character-set=utf8mb4
"""
import re, sys

def end_of_statement(s, i):
    q = None
    k = i
    while k < len(s):
        c = s[k]
        if q:
            if c == '\\': k += 2; continue
            if c == q:
                if s[k + 1:k + 2] == q: k += 2; continue
                q = None
        elif c in "'\"": q = c
        elif c == ';': return k
        k += 1
    return len(s)

def tuples_of(vals):
    out, depth, q, k, start = [], 0, None, 0, 0
    while k < len(vals):
        c = vals[k]
        if q:
            if c == '\\': k += 2; continue
            if c == q:
                if vals[k + 1:k + 2] == q: k += 2; continue
                q = None
        elif c in "'\"": q = c
        elif c == '(':
            if depth == 0: start = k
            depth += 1
        elif c == ')':
            depth -= 1
            if depth == 0: out.append(vals[start:k + 1])
        k += 1
    return out

def split_values(t):
    out, cur, q, k = [], '', None, 1
    while k < len(t) - 1:
        c = t[k]
        if q:
            cur += c
            if c == '\\': cur += t[k + 1]; k += 2; continue
            if c == q:
                if t[k + 1:k + 2] == q: cur += q; k += 2; continue
                q = None
        elif c in "'\"": q = c; cur += c
        elif c == ',': out.append(cur.strip()); cur = ''
        else: cur += c
        k += 1
    out.append(cur.strip())
    return out

def main(path):
    s = open(path, encoding='utf-8').read().replace('\r\n', '\n')
    m = re.search(r'INSERT INTO\s+jobs\s*\(', s)
    if not m:
        sys.stdout.write(s); return
    end = end_of_statement(s, m.start())
    stmt = s[m.start():end]
    vi = stmt.index('VALUES')
    head, vals = stmt[:vi], stmt[vi + 6:]
    cols = [c.strip() for c in head[head.index('(') + 1:head.rindex(')')].split(',') if c.strip()]
    pos = cols.index('company_description')
    rows = []
    for t in tuples_of(vals):
        v = split_values(t)
        if len(v) == len(cols) - 1: v.insert(pos, 'NULL')
        rows.append('(' + ','.join(v) + ')')
    sys.stdout.write(s[:m.start()] + head + 'VALUES\n' + ',\n'.join(rows) + s[end:])

if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else 'server/jobhot.sql')
