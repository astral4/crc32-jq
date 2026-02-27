# crc32-jq

This repository contains an implementation of the CRC-32C algorithm in [`jq`](https://jqlang.org), the command-line JSON processor.

`jq` isn't designed for this sort of thing (obviously), so we have to be creative with bitwise operations. Bitwise XOR isn't built-in, but we can easily implement it. We also construct a lookup table for evaluating the Castagnoli polynomial at input bytes. The result is formatted as a lowercase hexadecimal string.

## Further reading

- [`jqjq`](https://github.com/wader/jqjq), an implementation of `jq` in `jq`
- [CRC32 Demystified](https://github.com/Michaelangel007/crc32), a guide on implementing the CRC-32 algorithm
- [Forcing a file's CRC to any value](https://www.nayuki.io/page/forcing-a-files-crc-to-any-value)
