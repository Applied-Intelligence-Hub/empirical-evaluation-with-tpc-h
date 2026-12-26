#!/usr/bin/env python3

import argparse
import sys
import os
import time
import subprocess
from collections import defaultdict
from typing import Dict, List, Tuple, Optional
class NormGenerator:

    def __init__(self, output_dir: str = 'sf_10', scale_factor: int = 1, verbose: bool = False):
        self.output_dir = output_dir
        self.scale_factor = scale_factor
        self.verbose = verbose

    def log(self, message: str):
        if self.verbose:
            print(f"[*] {message}")

    def run(self) -> bool:
        os.makedirs(self.output_dir, exist_ok=True)
        self.log(f"Generating normalized tables (SF={self.scale_factor}) into '{self.output_dir}'...")

        try:
            subprocess.run(
                ["tpchgen-cli", "-s", str(self.scale_factor), "--output-dir", self.output_dir],
                check=True,
                text=True,
                capture_output=not self.verbose
            )
            self.log("Normalized tables generated successfully")
            return True
        except FileNotFoundError:
            print("[!] tpchgen-cli not found in PATH", file=sys.stderr)
            return False
        except subprocess.CalledProcessError as e:
            print(f"[!] tpchgen-cli failed with exit code {e.returncode}", file=sys.stderr)
            if e.stderr:
                print(e.stderr, file=sys.stderr)
            return False
class DenormGenerator:

    # Field delimiter in TPC-H files
    DELIM = '|'

    # Table indices for easier access
    REGION = 0
    NATION = 1
    SUPPLIER = 2
    PART = 3
    PARTSUPP = 4
    CUSTOMER = 5
    ORDERS = 6
    LINEITEM = 7

    TABLE_NAMES = [
        'region.tbl',
        'nation.tbl',
        'supplier.tbl',
        'part.tbl',
        'partsupp.tbl',
        'customer.tbl',
        'orders.tbl',
        'lineitem.tbl'
    ]

    def __init__(self, input_dir: str = '.', output_file: str = 'lineitem_denorm.tbl',
                 scale_factor: int = 1, verbose: bool = False):
        self.input_dir = input_dir
        self.output_file = output_file
        self.scale_factor = scale_factor
        self.verbose = verbose

        self.regions = {}
        self.nations = {}
        self.suppliers = {}
        self.parts = {}
        self.partsupps = {}
        self.customers = {}
        self.orders = {}

        self.line_count = 0
        self.error_count = 0

    def log(self, message: str):
        if self.verbose:
            print(f"[*] {message}")

    def error(self, message: str):
        print(f"[!] {message}", file=sys.stderr)
        self.error_count += 1

    def load_region(self):
        self.log("Loading region.tbl...")
        filepath = os.path.join(self.input_dir, 'region.tbl')

        try:
            with open(filepath, 'r') as f:
                for line in f:
                    line = line.rstrip('\n')
                    if not line:
                        continue
                    fields = line.split(self.DELIM)
                    if len(fields) >= 3:
                        regionkey = int(fields[0])
                        self.regions[regionkey] = {
                            'regionkey': regionkey,
                            'name': fields[1],
                            'comment': fields[2] if len(fields) > 2 else ''
                        }
            self.log(f"Loaded {len(self.regions)} regions")
        except FileNotFoundError:
            self.error(f"File not found: {filepath}")
            return False
        except Exception as e:
            self.error(f"Error loading region: {e}")
            return False

        return True

    def load_nation(self):
        self.log("Loading nation.tbl...")
        filepath = os.path.join(self.input_dir, 'nation.tbl')

        try:
            with open(filepath, 'r') as f:
                for line in f:
                    line = line.rstrip('\n')
                    if not line:
                        continue
                    fields = line.split(self.DELIM)
                    if len(fields) >= 3:
                        nationkey = int(fields[0])
                        self.nations[nationkey] = {
                            'nationkey': nationkey,
                            'name': fields[1],
                            'regionkey': int(fields[2]),
                            'comment': fields[3] if len(fields) > 3 else ''
                        }
            self.log(f"Loaded {len(self.nations)} nations")
        except FileNotFoundError:
            self.error(f"File not found: {filepath}")
            return False
        except Exception as e:
            self.error(f"Error loading nation: {e}")
            return False

        return True

    def load_supplier(self):
        self.log("Loading supplier.tbl...")
        filepath = os.path.join(self.input_dir, 'supplier.tbl')

        try:
            with open(filepath, 'r') as f:
                for line in f:
                    line = line.rstrip('\n')
                    if not line:
                        continue
                    fields = line.split(self.DELIM)
                    if len(fields) >= 7:
                        suppkey = int(fields[0])
                        self.suppliers[suppkey] = {
                            'suppkey': suppkey,
                            'name': fields[1],
                            'address': fields[2],
                            'nationkey': int(fields[3]),
                            'phone': fields[4],
                            'acctbal': float(fields[5]),
                            'comment': fields[6] if len(fields) > 6 else ''
                        }
            self.log(f"Loaded {len(self.suppliers)} suppliers")
        except FileNotFoundError:
            self.error(f"File not found: {filepath}")
            return False
        except Exception as e:
            self.error(f"Error loading supplier: {e}")
            return False

        return True

    def load_part(self):
        self.log("Loading part.tbl...")
        filepath = os.path.join(self.input_dir, 'part.tbl')

        try:
            with open(filepath, 'r') as f:
                for line in f:
                    line = line.rstrip('\n')
                    if not line:
                        continue
                    fields = line.split(self.DELIM)
                    if len(fields) >= 9:
                        partkey = int(fields[0])
                        self.parts[partkey] = {
                            'partkey': partkey,
                            'name': fields[1],
                            'mfgr': fields[2],
                            'brand': fields[3],
                            'type': fields[4],
                            'size': int(fields[5]),
                            'container': fields[6],
                            'retailprice': float(fields[7]),
                            'comment': fields[8] if len(fields) > 8 else ''
                        }
            self.log(f"Loaded {len(self.parts)} parts")
        except FileNotFoundError:
            self.error(f"File not found: {filepath}")
            return False
        except Exception as e:
            self.error(f"Error loading part: {e}")
            return False

        return True

    def load_partsupp(self):
        self.log("Loading partsupp.tbl...")
        filepath = os.path.join(self.input_dir, 'partsupp.tbl')

        try:
            with open(filepath, 'r') as f:
                for line in f:
                    line = line.rstrip('\n')
                    if not line:
                        continue
                    fields = line.split(self.DELIM)
                    if len(fields) >= 5:
                        partkey = int(fields[0])
                        suppkey = int(fields[1])
                        key = (partkey, suppkey)
                        self.partsupps[key] = {
                            'partkey': partkey,
                            'suppkey': suppkey,
                            'availqty': int(fields[2]),
                            'supplycost': float(fields[3]),
                            'comment': fields[4] if len(fields) > 4 else ''
                        }
            self.log(f"Loaded {len(self.partsupps)} partsupp records")
        except FileNotFoundError:
            self.error(f"File not found: {filepath}")
            return False
        except Exception as e:
            self.error(f"Error loading partsupp: {e}")
            return False

        return True

    def load_customer(self):
        self.log("Loading customer.tbl...")
        filepath = os.path.join(self.input_dir, 'customer.tbl')

        try:
            with open(filepath, 'r') as f:
                for line in f:
                    line = line.rstrip('\n')
                    if not line:
                        continue
                    fields = line.split(self.DELIM)
                    if len(fields) >= 8:
                        custkey = int(fields[0])
                        self.customers[custkey] = {
                            'custkey': custkey,
                            'name': fields[1],
                            'address': fields[2],
                            'nationkey': int(fields[3]),
                            'phone': fields[4],
                            'acctbal': float(fields[5]),
                            'mktsegment': fields[6],
                            'comment': fields[7] if len(fields) > 7 else ''
                        }
            self.log(f"Loaded {len(self.customers)} customers")
        except FileNotFoundError:
            self.error(f"File not found: {filepath}")
            return False
        except Exception as e:
            self.error(f"Error loading customer: {e}")
            return False

        return True

    def load_orders(self):
        self.log("Loading orders.tbl...")
        filepath = os.path.join(self.input_dir, 'orders.tbl')

        try:
            with open(filepath, 'r') as f:
                for line in f:
                    line = line.rstrip('\n')
                    if not line:
                        continue
                    fields = line.split(self.DELIM)
                    if len(fields) >= 9:
                        orderkey = int(fields[0])
                        self.orders[orderkey] = {
                            'orderkey': orderkey,
                            'custkey': int(fields[1]),
                            'orderstatus': fields[2],
                            'totalprice': float(fields[3]),
                            'orderdate': fields[4],
                            'orderpriority': fields[5],
                            'clerk': fields[6],
                            'shippriority': int(fields[7]),
                            'comment': fields[8] if len(fields) > 8 else ''
                        }
            self.log(f"Loaded {len(self.orders)} orders")
        except FileNotFoundError:
            self.error(f"File not found: {filepath}")
            return False
        except Exception as e:
            self.error(f"Error loading orders: {e}")
            return False

        return True

    def load_all_tables(self) -> bool:
        self.log(f"Loading TPC-H tables from: {self.input_dir}")

        success = True
        success = self.load_region() and success
        success = self.load_nation() and success
        success = self.load_supplier() and success
        success = self.load_part() and success
        success = self.load_partsupp() and success
        success = self.load_customer() and success
        success = self.load_orders() and success

        if not success:
            self.error("Failed to load one or more tables")
            return False

        self.log("All dimension tables loaded successfully")
        return True

    def generate(self) -> bool:
        self.log(f"Generating denormalized output: {self.output_file}")

        lineitem_file = os.path.join(self.input_dir, 'lineitem.tbl')

        try:
            with open(lineitem_file, 'r') as in_f, open(self.output_file, 'w') as out_f:
                for line in in_f:
                    line = line.rstrip('\n')
                    if not line:
                        continue

                    fields = line.split(self.DELIM)
                    if len(fields) < 16:
                        self.error(f"Invalid lineitem row (only {len(fields)} fields): {line[:50]}...")
                        continue

                    try:
                        # Parse lineitem fields
                        orderkey = int(fields[0])
                        partkey = int(fields[1])
                        suppkey = int(fields[2])
                        linenumber = int(fields[3])
                        quantity = float(fields[4])
                        extendedprice = float(fields[5])
                        discount = float(fields[6])
                        tax = float(fields[7])
                        returnflag = fields[8]
                        linestatus = fields[9]
                        shipdate = fields[10]
                        commitdate = fields[11]
                        receiptdate = fields[12]
                        shipinstruct = fields[13]
                        shipmode = fields[14]
                        comment = fields[15] if len(fields) > 15 else ''

                        # Get related data
                        if orderkey not in self.orders:
                            self.error(f"Order {orderkey} not found for lineitem {linenumber}")
                            continue

                        order = self.orders[orderkey]
                        custkey = order['custkey']

                        if custkey not in self.customers:
                            self.error(f"Customer {custkey} not found")
                            continue

                        customer = self.customers[custkey]

                        if partkey not in self.parts:
                            self.error(f"Part {partkey} not found")
                            continue

                        part = self.parts[partkey]

                        if suppkey not in self.suppliers:
                            self.error(f"Supplier {suppkey} not found")
                            continue

                        supplier = self.suppliers[suppkey]

                        # Get partsupp
                        ps_key = (partkey, suppkey)
                        if ps_key not in self.partsupps:
                            self.error(f"PartSupp ({partkey}, {suppkey}) not found")
                            continue

                        partsupp = self.partsupps[ps_key]

                        # Get supplier nation and region
                        supp_nationkey = supplier['nationkey']
                        if supp_nationkey not in self.nations:
                            self.error(f"Supplier nation {supp_nationkey} not found")
                            continue

                        supp_nation = self.nations[supp_nationkey]
                        supp_regionkey = supp_nation['regionkey']

                        if supp_regionkey not in self.regions:
                            self.error(f"Supplier region {supp_regionkey} not found")
                            continue

                        supp_region = self.regions[supp_regionkey]

                        # Get customer nation and region
                        cust_nationkey = customer['nationkey']
                        if cust_nationkey not in self.nations:
                            self.error(f"Customer nation {cust_nationkey} not found")
                            continue

                        cust_nation = self.nations[cust_nationkey]
                        cust_regionkey = cust_nation['regionkey']

                        if cust_regionkey not in self.regions:
                            self.error(f"Customer region {cust_regionkey} not found")
                            continue

                        cust_region = self.regions[cust_regionkey]

                        # LINEITEM columns
                        out_f.write(f"{orderkey}|")
                        out_f.write(f"{partkey}|")
                        out_f.write(f"{suppkey}|")
                        out_f.write(f"{linenumber}|")
                        out_f.write(f"{quantity:.2f}|")
                        out_f.write(f"{extendedprice:.2f}|")
                        out_f.write(f"{discount:.2f}|")
                        out_f.write(f"{tax:.2f}|")
                        out_f.write(f"{returnflag}|")
                        out_f.write(f"{linestatus}|")
                        out_f.write(f"{shipdate}|")
                        out_f.write(f"{commitdate}|")
                        out_f.write(f"{receiptdate}|")
                        out_f.write(f"{shipinstruct}|")
                        out_f.write(f"{shipmode}|")
                        out_f.write(f"{comment}|")

                        # ORDERS columns
                        out_f.write(f"{order['orderstatus']}|")
                        out_f.write(f"{order['totalprice']:.2f}|")
                        out_f.write(f"{order['orderdate']}|")
                        out_f.write(f"{order['orderpriority']}|")
                        out_f.write(f"{order['clerk']}|")
                        out_f.write(f"{order['shippriority']}|")
                        out_f.write(f"{order['comment']}|")

                        # CUSTOMER columns
                        out_f.write(f"{customer['custkey']}|")
                        out_f.write(f"{customer['name']}|")
                        out_f.write(f"{customer['address']}|")
                        out_f.write(f"{customer['phone']}|")
                        out_f.write(f"{customer['acctbal']:.2f}|")
                        out_f.write(f"{customer['mktsegment']}|")
                        out_f.write(f"{customer['comment']}|")
                        out_f.write(f"{customer['nationkey']}|")

                        # PART columns
                        out_f.write(f"{part['name']}|")
                        out_f.write(f"{part['mfgr']}|")
                        out_f.write(f"{part['brand']}|")
                        out_f.write(f"{part['type']}|")
                        out_f.write(f"{part['size']}|")
                        out_f.write(f"{part['container']}|")
                        out_f.write(f"{part['retailprice']:.2f}|")
                        out_f.write(f"{part['comment']}|")

                        # SUPPLIER columns
                        out_f.write(f"{supplier['name']}|")
                        out_f.write(f"{supplier['address']}|")
                        out_f.write(f"{supplier['phone']}|")
                        out_f.write(f"{supplier['acctbal']:.2f}|")
                        out_f.write(f"{supplier['comment']}|")
                        out_f.write(f"{supplier['nationkey']}|")

                        # PARTSUPP columns
                        out_f.write(f"{partsupp['availqty']}|")
                        out_f.write(f"{partsupp['supplycost']:.2f}|")
                        out_f.write(f"{partsupp['comment']}|")

                        # NATION (Supplier) columns
                        #out_f.write(f"{supp_nation['nationkey']}|")
                        out_f.write(f"{supp_nation['name']}|")
                        out_f.write(f"{supp_nation['regionkey']}|")
                        out_f.write(f"{supp_nation['comment']}|")

                        # REGION (Supplier) columns
                        #out_f.write(f"{supp_region['regionkey']}|")
                        out_f.write(f"{supp_region['name']}|")
                        out_f.write(f"{supp_region['comment']}|")

                        # NATION (Customer) columns
                        #out_f.write(f"{cust_nation['nationkey']}|") Linha redundante
                        out_f.write(f"{cust_nation['name']}|")
                        out_f.write(f"{cust_nation['regionkey']}|")
                        out_f.write(f"{cust_nation['comment']}|")

                        # REGION (Customer) columns
                        #out_f.write(f"{cust_region['regionkey']}|") Linha redundante
                        out_f.write(f"{cust_region['name']}|")
                        out_f.write(f"{cust_region['comment']}\n")

                        self.line_count += 1
                        if self.verbose and self.line_count % 100000 == 0:
                            print(f"  Processed {self.line_count} lineitems...")

                    except (ValueError, IndexError) as e:
                        self.error(f"Error parsing lineitem row: {e}")
                        continue

            self.log(f"Successfully generated {self.line_count} denormalized rows")
            return True

        except FileNotFoundError:
            self.error(f"Lineitem file not found: {lineitem_file}")
            return False
        except Exception as e:
            self.error(f"Error generating denormalized data: {e}")
            return False

    def run(self) -> bool:
        if not self.load_all_tables():
            return False

        if not self.generate():
            return False

        print(f"\n✓ Denormalization complete!")
        print(f"  Output file: {self.output_file}")
        print(f"  Rows generated: {self.line_count:,}")
        if self.error_count > 0:
            print(f"  Errors: {self.error_count}")

        return True


def main():
    start_time = time.time()
    parser = argparse.ArgumentParser(
        description='TPC-H Denormalized Table Generator',
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog='''
Examples:
  python denorm_generator.py -d . -o lineitem_denorm.tbl
  python denorm_generator.py -d /path/to/tbl/files -s 10 -v
  python denorm_generator.py --help
        '''
    )

    parser.add_argument('-d', '--dir', dest='input_dir', default='.',
                        help='Input directory containing .tbl files (default: current directory)')
    parser.add_argument('-o', '--output', dest='output_file', default='lineitem_denorm.tbl',
                        help='Output file name (default: lineitem_denorm.tbl)')
    parser.add_argument('-s', '--scale', dest='scale_factor', type=int, default=1,
                        help='Scale factor (informational, default: 1)')
    parser.add_argument('-v', '--verbose', dest='verbose', action='store_true',
                        help='Verbose output')

    args = parser.parse_args()

    generated_dir = args.input_dir if args.input_dir != '.' else f"sf_{args.scale_factor}"

    norm_generator = NormGenerator(
        output_dir=generated_dir,
        scale_factor=args.scale_factor,
        verbose=args.verbose
    )
    if not norm_generator.run():
        return 1

    generator = DenormGenerator(
        input_dir=generated_dir,
        output_file=args.output_file,
        scale_factor=args.scale_factor,
        verbose=args.verbose
    )
    success = generator.run()
    end_time = time.time()
    runtime = end_time - start_time
    print(f"The function took {runtime} seconds to execute.")
    return 0 if success else 1


if __name__ == '__main__':
    sys.exit(main())

