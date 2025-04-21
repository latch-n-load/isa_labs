"""
Single port (1 read/write) SRAM with 32-bit words (with byte write-enable).
"""

word_size = 32 # Bits
num_words = 128 # Change this to the desired size
human_byte_size = "{:.0f}kbytes".format((word_size * num_words)/1024/8)

# Allow byte writes
write_size = 8 # Bits

# Dual port
num_rw_ports = 1
num_r_ports = 0
num_w_ports = 0
ports_human = '1rw'

import os
exec(open(os.path.join(os.path.dirname(__file__), 'sky130_sram_common.py')).read())

# Fixes for some configuration errors
num_spare_cols = 1 if (num_rw_ports + num_r_ports + num_w_ports) % 2 else 0
num_spare_rows = num_spare_cols
words_per_row = 1 if num_words <= 128 else None # None: calculate automatically, may have issues
route_supplies = "ring"
