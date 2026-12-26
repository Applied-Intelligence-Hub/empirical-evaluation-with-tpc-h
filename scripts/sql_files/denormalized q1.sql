select $q$
explain (analyze, buffers, format json)
SELECT
    L_RETURNFLAG,
    L_LINESTATUS,
    sum(L_QUANTITY) as sum_qty,
    sum(L_EXTENDEDPRICE) as sum_base_price,
    sum(L_EXTENDEDPRICE * (1 - L_DISCOUNT)) as sum_disc_price,
    sum(L_EXTENDEDPRICE * (1 - L_DISCOUNT) * (1 + L_TAX)) as sum_charge,
    avg(L_QUANTITY) as avg_qty,
    avg(L_EXTENDEDPRICE) as avg_price,
    avg(L_DISCOUNT) as avg_disc,
    count(*) as count_order
FROM
    LINEITEM_DENORM
WHERE
    L_SHIPDATE <= CAST('1998-12-01' AS DATE) - INTERVAL '90 days'
GROUP BY
    L_RETURNFLAG,
    L_LINESTATUS
ORDER BY
    L_RETURNFLAG,
    L_LINESTATUS;

$q$
FROM generate_series(1,25)
\gexec
