
CREATE TABLE  IF NOT EXISTS "LINEITEM_DENORM"(
    -- LINEITEM columns
    L_ORDERKEY          INTEGER NOT NULL,
    L_PARTKEY           INTEGER NOT NULL,
    L_SUPPKEY           INTEGER NOT NULL,
    L_LINENUMBER        INTEGER NOT NULL,
    L_QUANTITY          DECIMAL(15,2) NOT NULL,
    L_EXTENDEDPRICE     DECIMAL(15,2) NOT NULL,
    L_DISCOUNT          DECIMAL(15,2) NOT NULL,
    L_TAX               DECIMAL(15,2) NOT NULL,
    L_RETURNFLAG        CHAR(1) NOT NULL,
    L_LINESTATUS        CHAR(1) NOT NULL,
    L_SHIPDATE          DATE NOT NULL,
    L_COMMITDATE        DATE NOT NULL,
    L_RECEIPTDATE       DATE NOT NULL,
    L_SHIPINSTRUCT      CHAR(25) NOT NULL,
    L_SHIPMODE          CHAR(10) NOT NULL,
    L_COMMENT           VARCHAR(44) NOT NULL,
    
    -- ORDERS columns
    O_ORDERSTATUS       CHAR(1) NOT NULL,
    O_TOTALPRICE        DECIMAL(15,2) NOT NULL,
    O_ORDERDATE         DATE NOT NULL,
    O_ORDERPRIORITY     CHAR(15) NOT NULL,
    O_CLERK             CHAR(15) NOT NULL,
    O_SHIPPRIORITY      INTEGER NOT NULL,
    O_COMMENT           VARCHAR(79) NOT NULL,
    
    -- CUSTOMER columns
    C_CUSTKEY           INTEGER NOT NULL,
    C_NAME              VARCHAR(25) NOT NULL,
    C_ADDRESS           VARCHAR(40) NOT NULL,
    C_PHONE             CHAR(15) NOT NULL,
    C_ACCTBAL           DECIMAL(15,2) NOT NULL,
    C_MKTSEGMENT        CHAR(10) NOT NULL,
    C_COMMENT           VARCHAR(117) NOT NULL,
    C_NATIONKEY         INTEGER NOT NULL,
    
    -- PART columns
    P_NAME              VARCHAR(55) NOT NULL,
    P_MFGR              CHAR(25) NOT NULL,
    P_BRAND             CHAR(10) NOT NULL,
    P_TYPE              VARCHAR(25) NOT NULL,
    P_SIZE              INTEGER NOT NULL,
    P_CONTAINER         CHAR(10) NOT NULL,
    P_RETAILPRICE       DECIMAL(15,2) NOT NULL,
    P_COMMENT           VARCHAR(23) NOT NULL,
    
    -- SUPPLIER columns
    S_NAME              CHAR(25) NOT NULL,
    S_ADDRESS           VARCHAR(40) NOT NULL,
    S_PHONE             CHAR(15) NOT NULL,
    S_ACCTBAL           DECIMAL(15,2) NOT NULL,
    S_COMMENT           VARCHAR(101) NOT NULL,
    S_NATIONKEY         INTEGER NOT NULL,
    
    -- PARTSUPP columns
    PS_AVAILQTY         INTEGER NOT NULL,
    PS_SUPPLYCOST       DECIMAL(15,2) NOT NULL,
    PS_COMMENT          VARCHAR(199) NOT NULL,
    
    -- NATION (Supplier) columns
    SN_NAME             CHAR(25) NOT NULL,
    SN_REGIONKEY        INTEGER NOT NULL,
    SN_COMMENT          VARCHAR(152),
    
    -- REGION (Supplier Region) columns
    SR_NAME             CHAR(25) NOT NULL,
    SR_COMMENT          VARCHAR(152),
    
    -- NATION (Customer) columns
    CN_NAME             CHAR(25) NOT NULL,
    CN_REGIONKEY        INTEGER NOT NULL,
    CN_COMMENT          VARCHAR(152),
    
    -- REGION (Customer Region) columns
    CR_NAME             CHAR(25) NOT NULL,
    CR_COMMENT          VARCHAR(152)

);    

-- PRIMARY KEY (added after the indexes)
ALTER TABLE LINEITEM_DENORM ADD CONSTRAINT LINEITEM_DENORM_PK PRIMARY KEY (L_ORDERKEY, L_LINENUMBER);
