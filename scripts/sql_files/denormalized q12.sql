select $q$
EXPLAIN (ANALYZE,buffers, format json)
SELECT
    L_SHIPMODE,
    sum(case
        when O_ORDERPRIORITY = '1-URGENT'
            or O_ORDERPRIORITY = '2-HIGH'
        then 1
        else 0
    end) as high_line_count,
    sum(case
        when O_ORDERPRIORITY <> '1-URGENT'
            and O_ORDERPRIORITY <> '2-HIGH'
        then 1
        else 0
    end) as low_line_count
FROM
    LINEITEM_DENORM
WHERE
    L_SHIPMODE in ('MAIL', 'SHIP')
    AND L_COMMITDATE < L_RECEIPTDATE
    AND L_SHIPDATE < L_COMMITDATE
    AND L_RECEIPTDATE >= date '1994-01-01'
    AND L_RECEIPTDATE < date '1994-01-01' + interval '1 year'
GROUP BY
    L_SHIPMODE
ORDER BY
    L_SHIPMODE;

$q$
FROM generate_series(1,25)
\gexec