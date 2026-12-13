import sys
for f in sys.argv[1:]:
    t = [float(x) for x in open(f)]
    d = sorted((b - a) * 1000 for a, b in zip(t, t[1:]) if b - a < 0.5)
    print("%s: %d vueltas, media %.1f ms, mediana %.1f, p10 %.1f, p90 %.1f, max %.1f" % (
        f.split("/")[-1], len(d), sum(d) / len(d), d[len(d)//2], d[len(d)//10], d[len(d)*9//10], d[-1]))
