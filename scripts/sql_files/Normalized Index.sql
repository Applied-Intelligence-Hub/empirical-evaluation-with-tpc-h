CREATE INDEX idx_orders_custkey ON orders (o_custkey);
CREATE INDEX idx_lineitem_orderkey ON lineitem (l_orderkey);
CREATE INDEX idx_lineitem_partkey ON lineitem (l_partkey);
CREATE INDEX idx_lineitem_part_supp ON lineitem (l_partkey, l_suppkey);
CREATE INDEX idx_lineitem_shipdate ON lineitem (l_shipdate);
CREATE INDEX idx_lineitem_linestatus on lineitem (l_linestatus);
CREATE INDEX idx_lineitem_returnflag on lineitem (l_returnflag);
CREATE INDEX idx_lineitem_shipmode on lineitem (l_shipmode);
CREATE INDEX idx_orders_orderdate ON orders (o_orderdate);
CREATE INDEX idx_customer_mktsegment ON customer (c_mktsegment);
CREATE INDEX idx_part_type_size ON part (p_type, p_size);

--Query-focused indexes
--q1
CREATE INDEX idx_lineitem_q1_covering ON lineitem (l_shipdate)
INCLUDE (l_quantity, l_extendedprice, l_discount, l_tax, l_returnflag, l_linestatus);
CREATE INDEX IDX_Q3_LINEITEM_COVERING ON LINEITEM (L_ORDERKEY, L_SHIPDATE) INCLUDE (L_EXTENDEDPRICE, L_DISCOUNT);
--q3
CREATE INDEX IDX_Q3_ORDERS_COVERING ON ORDERS (O_ORDERKEY, O_ORDERDATE, O_CUSTKEY) INCLUDE (O_SHIPPRIORITY);
CREATE INDEX IDX_Q3_CUSTOMER_COVERING ON CUSTOMER (C_MKTSEGMENT, C_CUSTKEY);
--q6
CREATE INDEX IDX_Q6_LINEITEM_COVERING ON LINEITEM(L_SHIPDATE, L_DISCOUNT, L_QUANTITY) INCLUDE (L_EXTENDEDPRICE);
--q10
CREATE INDEX IDX_Q10_CUSTOMER_COVERING ON CUSTOMER (C_CUSTKEY, C_NATIONKEY) INCLUDE (C_NAME,C_ACCTBAL,C_ADDRESS, C_PHONE,C_COMMENT);
CREATE INDEX IDX_Q10_LINEITEM_COVERING ON LINEITEM (L_ORDERKEY) INCLUDE (L_RETURNFLAG, L_EXTENDEDPRICE, L_DISCOUNT);
CREATE INDEX IDX_Q12_ORDER_COVERING ON orders(o_orderkey) INCLUDE (o_orderpriority);
--q12
CREATE INDEX IDX_Q12_LINEITEM_COVERING on lineitem(l_receiptdate, l_shipmode, l_orderkey) include (l_commitdate, l_shipdate);
