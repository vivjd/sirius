-- Copyright 2025 Sirius Contributors
--
-- Licensed under the Apache License, Version 2.0 (the "License");
-- you may not use this file except in compliance with the License.
-- You may obtain a copy of the License at
--
--     http://www.apache.org/licenses/LICENSE-2.0
--
-- Unless required by applicable law or agreed to in writing, software
-- distributed under the License is distributed on an "AS IS" BASIS,
-- WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
-- See the License for the specific language governing permissions and
-- limitations under the License.

DROP TABLE IF EXISTS lineitem;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS partsupp;
DROP TABLE IF EXISTS supplier;
DROP TABLE IF EXISTS part;
DROP TABLE IF EXISTS nation;
DROP TABLE IF EXISTS region;

CREATE TABLE region  (
  r_regionkey  BIGINT PRIMARY KEY,
  r_name       CHAR(25),
  r_comment    VARCHAR(152)
);

CREATE TABLE nation  (
  n_nationkey  BIGINT PRIMARY KEY,
  n_name       CHAR(25),
  n_regionkey  BIGINT,
  n_comment    VARCHAR(152)
);

CREATE TABLE part  (
  p_partkey     BIGINT PRIMARY KEY,
  p_name        VARCHAR(55),
  p_mfgr        CHAR(25),
  p_brand       CHAR(10),
  p_type        VARCHAR(25),
  p_size        BIGINT,
  p_container   CHAR(10),
  p_retailprice DOUBLE,
  p_comment     VARCHAR(23)
);

CREATE TABLE supplier (
  s_suppkey   BIGINT PRIMARY KEY,
  s_name      CHAR(25),
  s_address   VARCHAR(40),
  s_nationkey BIGINT,
  s_phone     CHAR(15),
  s_acctbal   DOUBLE,
  s_comment   VARCHAR(101)
);

CREATE TABLE partsupp (
  ps_partkey     BIGINT,
  ps_suppkey     BIGINT,
  ps_availqty    BIGINT,
  ps_supplycost  DOUBLE,
  ps_comment     VARCHAR(199),
  UNIQUE(ps_partkey, ps_suppkey)
);

CREATE TABLE customer (
  c_custkey    BIGINT PRIMARY KEY,
  c_name       VARCHAR(25),
  c_address    VARCHAR(40),
  c_nationkey  BIGINT,
  c_phone      CHAR(15),
  c_acctbal    DOUBLE,
  c_mktsegment CHAR(10),
  c_comment    VARCHAR(117)
);

CREATE TABLE orders  (
  o_orderkey      BIGINT PRIMARY KEY,
  o_custkey       BIGINT,
  o_orderstatus   CHAR(1),
  o_totalprice    DOUBLE,
  o_orderdate     DATE,
  o_orderpriority CHAR(15),
  o_clerk         CHAR(15),
  o_shippriority  BIGINT,
  o_comment       VARCHAR(79)
);

CREATE TABLE lineitem (
  l_orderkey      BIGINT,
  l_partkey       BIGINT,
  l_suppkey       BIGINT,
  l_linenumber    BIGINT,
  l_quantity      DOUBLE,
  l_extendedprice DOUBLE,
  l_discount      DOUBLE,
  l_tax           DOUBLE,
  l_returnflag    CHAR(1),
  l_linestatus    CHAR(1),
  l_shipdate      DATE,
  l_commitdate    DATE,
  l_receiptdate   DATE,
  l_shipinstruct  CHAR(25),
  l_shipmode      CHAR(10),
  l_comment       VARCHAR(44)
);

COPY orders
FROM '/mydata/tpch-tool/TPC-H/data/orders.tbl'
WITH (
  HEADER false,
  DELIMITER '|',
  QUOTE '',
  ESCAPE '',
  DATEFORMAT '%Y-%m-%d',
  NULL_PADDING true,
  SAMPLE_SIZE -1
);

COPY lineitem
FROM '/mydata/tpch-tool/TPC-H/data/lineitem.tbl'
WITH (
  HEADER false,
  DELIMITER '|',
  QUOTE '',
  ESCAPE '',
  DATEFORMAT '%Y-%m-%d',
  NULL_PADDING true,
  SAMPLE_SIZE -1
);

COPY supplier
FROM '/mydata/tpch-tool/TPC-H/data/supplier.tbl'
WITH (
  HEADER false,
  DELIMITER '|',
  QUOTE '',
  ESCAPE '',
  NULL_PADDING true,
  SAMPLE_SIZE -1
);

COPY part
FROM '/mydata/tpch-tool/TPC-H/data/part.tbl'
WITH (
  HEADER false,
  DELIMITER '|',
  QUOTE '',
  ESCAPE '',
  NULL_PADDING true,
  SAMPLE_SIZE -1
);

COPY customer
FROM '/mydata/tpch-tool/TPC-H/data/customer.tbl'
WITH (
  HEADER false,
  DELIMITER '|',
  QUOTE '',
  ESCAPE '',
  NULL_PADDING true,
  SAMPLE_SIZE -1
);

COPY partsupp
FROM '/mydata/tpch-tool/TPC-H/data/partsupp.tbl'
WITH (
  HEADER false,
  DELIMITER '|',
  QUOTE '',
  ESCAPE '',
  NULL_PADDING true,
  SAMPLE_SIZE -1
);

COPY nation
FROM '/mydata/tpch-tool/TPC-H/data/nation.tbl'
WITH (
  HEADER false,
  DELIMITER '|',
  QUOTE '',
  ESCAPE '',
  NULL_PADDING true,
  SAMPLE_SIZE -1
);

COPY region
FROM '/mydata/tpch-tool/TPC-H/data/region.tbl'
WITH (
  HEADER false,
  DELIMITER '|',
  QUOTE '',
  ESCAPE '',
  NULL_PADDING true,
  SAMPLE_SIZE -1
);