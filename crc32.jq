# bitwise XOR
def bxor(a; b):
  # state: [a_left, b_left, result_accum, bit_pos_val]
  def _go:
    if .[0] == 0 and .[1] == 0 then .[2]
    else
      [ (.[0] / 2 | floor),
        (.[1] / 2 | floor),
        (.[2] + (if (.[0] % 2) != (.[1] % 2) then .[3] else 0 end)),
        (.[3] * 2) ]
      | _go
    end;
  [a, b, 0, 1] | _go;

# build the 256-entry CRC-32 LUT
# compute LUT[i] by starting with v = i, then doing 8 rounds of
# v = (v & 1 ? (v >> 1) xor 0x82f63b78 : v >> 1)
def crc32_lut:
  [ range(256) |
    reduce range(8) as $_ (.;
      if . % 2 == 1 then bxor(. / 2 | floor; 2197175160)
      else . / 2 | floor
      end
    )
  ];

def int_to_hex_str:
  def hex_digit: . as $d | "0123456789abcdef"[$d:$d + 1];
  [ range(8) | 0 ] as $zeros |
  def _digits:
    if . == 0 then []
    else [(. % 16 | hex_digit)] + ((. / 16 | floor) | _digits)
    end;
  if . == 0 then "00000000"
  else
    _digits | reverse | join("") |
    if length < 8 then ("00000000" + .)[-8:] else . end
  end;

def crc32:
  . as $input |
  ($input | explode) as $bytes |
  crc32_lut as $lut |
  ( reduce $bytes[] as $byte (
      4294967295;                         # 0xffffffff
      bxor(. % 256; $byte) as $index |    # (crc ^ byte) & 0xFF
      bxor($lut[$index]; . / 256 | floor) # LUT[index] ^ (crc >> 8)
    )
  ) |
  bxor(.; 4294967295) |
  int_to_hex_str;


. as $input |
{ crc32: ($input | crc32) }
