select $q$
explain (analyze,buffers, format json)
SELECT
    L_ORDERKEY,
    O_ORDERDATE,
    O_SHIPPRIORITY,
    sum(L_EXTENDEDPRICE * (1 - L_DISCOUNT)) as revenue
FROM
    LINEITEM_DENORM
WHERE
    C_MKTSEGMENT = 'BUILDING'
    AND O_ORDERDATE < cast('1995-03-15' as date)
    AND L_SHIPDATE > cast('1995-03-15' as date)
GROUP BY
    L_ORDERKEY,
    O_ORDERDATE,
    O_SHIPPRIORITY
ORDER BY
    revenue desc,
    O_ORDERDATE
limit 10;

$q$
FROM generate_series(1,25)
\gexec