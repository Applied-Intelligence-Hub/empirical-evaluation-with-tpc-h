-- Create Normalized Q3 Materialized View
CREATE MATERIALIZED VIEW mv_tpch_q3 AS
SELECT
    l.l_orderkey,
    SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue,
    o.o_orderdate,
    o.o_shippriority,
    c.c_mktsegment,
    l.l_shipdate
FROM customer c
JOIN orders o
    ON c.c_custkey = o.o_custkey
JOIN lineitem l
    ON l.l_orderkey = o.o_orderkey
GROUP BY
    l.l_orderkey,
    o.o_orderdate,
    o.o_shippriority,
    c.c_mktsegment,
    l.l_shipdate;

-- Indexes
CREATE UNIQUE INDEX idx_mv_tpch_q3_pk
ON mv_tpch_q3 (l_orderkey, l_shipdate);

CREATE INDEX idx_mv_tpch_q3_filter
ON mv_tpch_q3 (c_mktsegment, o_orderdate, l_shipdate);
-- Query Q3 through the materialized view
select $q$
explain (analyze, buffers, format text)
SELECT
    l_orderkey,
    SUM(revenue) AS revenue,
    o_orderdate,
    o_shippriority
FROM mv_tpch_q3
WHERE c_mktsegment = 'BUILDING'
  AND o_orderdate < DATE '1995-03-15'
  AND l_shipdate > DATE '1995-03-15'
GROUP BY
    l_orderkey,
    o_orderdate,
    o_shippriority
ORDER BY
    revenue DESC,
    o_orderdate ASC
LIMIT 10;
$q$
FROM generate_series(1,25)
\gexec
\o
