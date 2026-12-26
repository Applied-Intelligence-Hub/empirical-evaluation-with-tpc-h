CREATE TABLE IF NOT EXISTS "region" (
  "r_regionkey" INT NOT NULL,
  "r_name"      CHAR(25) NOT NULL,
  "r_comment"   VARCHAR(152) NOT NULL);


CREATE TABLE IF NOT EXISTS "nation" (
  "n_nationkey" INT NOT NULL,
  "n_name"      CHAR(25) NOT NULL,
  "n_regionkey" INT NOT NULL,
  "n_comment"   VARCHAR(152) NOT NULL);


CREATE TABLE IF NOT EXISTS "supplier" (
  "s_suppkey"   INT NOT NULL,
  "s_name"      CHAR(25) NOT NULL,
  "s_address"   VARCHAR(40) NOT NULL,
  "s_nationkey" INT NOT NULL,
  "s_phone"     CHAR(15) NOT NULL,
  "s_acctbal"   DECIMAL(15,2) NOT NULL,
  "s_comment"   VARCHAR(101) NOT NULL);

CREATE TABLE IF NOT EXISTS "customer" (
  "c_custkey"    INT NOT NULL,
  "c_name"       VARCHAR(25) NOT NULL,
  "c_address"    VARCHAR(40) NOT NULL,
  "c_nationkey"  INT NOT NULL,
  "c_phone"      CHAR(15) NOT NULL,
  "c_acctbal"    DECIMAL(15,2) NOT NULL,
  "c_mktsegment" CHAR(10) NOT NULL,
  "c_comment"    VARCHAR(117) NOT NULL);

CREATE TABLE IF NOT EXISTS "part" (
  "p_partkey"     INT NOT NULL,
  "p_name"        VARCHAR(55) NOT NULL,
  "p_mfgr"        CHAR(25) NOT NULL,
  "p_brand"       CHAR(10) NOT NULL,
  "p_type"        VARCHAR(25) NOT NULL,
  "p_size"        INT NOT NULL,
  "p_container"   CHAR(10) NOT NULL,
  "p_retailprice" DECIMAL(15,2) NOT NULL,
  "p_comment"     VARCHAR(23) NOT NULL);

CREATE TABLE IF NOT EXISTS "partsupp" (
  "ps_partkey"    INT NOT NULL,
  "ps_suppkey"    INT NOT NULL,
  "ps_availqty"   INT NOT NULL,
  "ps_supplycost" DECIMAL(15,2) NOT NULL,
  "ps_comment"    VARCHAR(199) NOT NULL);

CREATE TABLE IF NOT EXISTS "orders" (
  "o_orderkey"      INT NOT NULL,
  "o_custkey"       INT NOT NULL, 
  "o_orderstatus"   CHAR(1) NOT NULL,
  "o_totalprice"    DECIMAL(15,2) NOT NULL,
  "o_orderdate"     DATE NOT NULL,
  "o_orderpriority" CHAR(15) NOT NULL,
  "o_clerk"         CHAR(15) NOT NULL,
  "o_shippriority"  INT NOT NULL,
  "o_comment"       VARCHAR(79) NOT NULL);

CREATE TABLE IF NOT EXISTS "lineitem"(
  "l_orderkey"      INT NOT NULL,
  "l_partkey"       INT NOT NULL,
  "l_suppkey"       INT NOT NULL,
  "l_linenumber"    INT NOT NULL,
  "l_quantity"      DECIMAL(15,2) NOT NULL,
  "l_extendedprice" DECIMAL(15,2) NOT NULL,
  "l_discount"      DECIMAL(15,2) NOT NULL,
  "l_tax"           DECIMAL(15,2) NOT NULL,
  "l_returnflag"    CHAR(1) NOT NULL,
  "l_linestatus"    CHAR(1) NOT NULL,
  "l_shipdate"      DATE NOT NULL,
  "l_commitdate"    DATE NOT NULL,
  "l_receiptdate"   DATE NOT NULL,
  "l_shipinstruct"  CHAR(25) NOT NULL,
  "l_shipmode"      CHAR(10) NOT NULL,
  "l_comment"       VARCHAR(44) NOT NULL);

-- PRIMARY KEYS (added after the index creation)
alter table region add constraint region_pkey PRIMARY KEY ("r_regionkey");

alter table nation add constraint nation_pkey PRIMARY KEY ("n_nationkey");
alter table nation add CONSTRAINT nation_n_regionkey_fkey FOREIGN KEY (n_regionkey) REFERENCES region (r_regionkey);
alter table supplier add constraint supplier_pkey PRIMARY KEY ("s_suppkey");
alter table supplier add CONSTRAINT supplier_s_nationkey_fkey FOREIGN KEY (s_nationkey) REFERENCES nation (n_nationkey);

alter table customer add constraint customer_pkey PRIMARY KEY ("c_custkey");
alter table customer add CONSTRAINT customer_c_nationkey_fkey FOREIGN KEY (c_nationkey) REFERENCES nation (n_nationkey);

alter table part add constraint part_pkey PRIMARY KEY ("p_partkey");

alter table partsupp add constraint partsupp_pkey PRIMARY KEY ("ps_partkey","ps_suppkey");

alter table partsupp add CONSTRAINT partsupp_ps_partkey_fkey FOREIGN KEY (ps_partkey) REFERENCES part (p_partkey);
alter table partsupp add CONSTRAINT partsupp_ps_suppkey_fkey FOREIGN KEY (ps_suppkey) REFERENCES supplier (s_suppkey);

alter table orders add constraint orders_pkey PRIMARY KEY ("o_orderkey");
alter table orders add CONSTRAINT orders_o_custkey_fkey FOREIGN KEY (o_custkey) REFERENCES customer (c_custkey);

alter table lineitem add constraint lineitem_pkey PRIMARY KEY ("l_orderkey","l_linenumber");
alter table lineitem add CONSTRAINT lineitem_l_orderkey_fkey FOREIGN KEY (l_orderkey) REFERENCES orders (o_orderkey);
alter table lineitem add CONSTRAINT lineitem_l_partkey_fkey FOREIGN KEY (l_partkey) REFERENCES part (p_partkey);
alter table lineitem add CONSTRAINT lineitem_l_suppkey_fkey FOREIGN KEY (l_suppkey) REFERENCES supplier (s_suppkey);

alter table lineitem add CONSTRAINT fk_lineitem_partsupp FOREIGN KEY (l_partkey, l_suppkey) REFERENCES partsupp (ps_partkey, ps_suppkey);
