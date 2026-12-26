select $q$
EXPLAIN (ANALYZE, buffers, format json)
SELECT
    sum(L_EXTENDEDPRICE * L_DISCOUNT) as revenue
FROM
    LINEITEM_DENORM
WHERE
    L_SHIPDATE >= cast('1994-01-01' as date)
    AND L_SHIPDATE < cast('1994-01-01' as date) + Interval '1 year'
    AND L_DISCOUNT between 0.06 - 0.01 and 0.06 + 0.01
    AND L_QUANTITY < 24;
$q$
FROM generate_series(1,25)
\gexec