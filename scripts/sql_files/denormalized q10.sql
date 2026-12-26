select $q$
EXPLAIN (ANALYZE,buffers, format json)
SELECT
    C_CUSTKEY,
    C_NAME,
    sum(L_EXTENDEDPRICE * (1 - L_DISCOUNT)) as revenue,
    C_ACCTBAL,
    CN_NAME,
    C_ADDRESS,
    C_PHONE,
    C_COMMENT
FROM
    LINEITEM_DENORM
WHERE
    L_RETURNFLAG = 'R'
    AND O_ORDERDATE >= date '1993-10-01'
    AND O_ORDERDATE < date '1993-10-01' + interval '3 months'
GROUP BY
    C_CUSTKEY,
    C_NAME,
    C_ACCTBAL,
    C_PHONE,
    CN_NAME,
    C_ADDRESS,
    C_COMMENT
ORDER BY
    revenue desc
limit 20;
$q$
FROM generate_series(1,25)
\gexec