Summary of the command line interface available on OpenTRV devices.
- Note that not all commands/outputs are available on all devices.
- Links to more detailed information are provided, where available.
- This document is not complete or exhaustive.

# Secure Pairing
| Command |  Description | Expected Response |
| --- | :--- | :--- |
| `K B ...` | Set a new encryption key. `...` should be a sequence of 16 bytes written as hexadecimal, separated by spaces. |  |
| `K B *` | Clear the encryption key, if set. |  |
| `A ...` | Add a node association. `...` should be the ID of the node to be associated with this device. It should be 8 bytes and written as hexadecimal, separated by spaces. Up to 8 associations may be stored on V0p2 devices. |  |
| `A *` | Clear all associated node IDs. |  |
| `A ?` |  Print a list of associated node IDs. Will print the first two and last byte of each node ID in hexadecimal. |  | 

For more information, see [Pairing Devices](https://github.com/opentrv/OTWiki/wiki/Pairing-Devices)

# Warnings and Errors
Tokens beginning with `?` are warnings and those beginning with  `!` are errors.
Some tokens will be followed by additional information. These will be indicated by an `...`

## Main warnings:
| Warning | Explanation | Solution |
| --- | :--- | :--- |
| `!SH` | Possible stack overflow. |  |
| `!TX ...` | TX failure |  |
| `!r2` | Secondary radio failure |  |
| `?BD` | Boiler driver is not being updated. | Make sure remoteCallForHeatRX() is called in main loop. |
| `?RX ...` | RX of a frame failed |  |

## Additional Info:
### !TX
- `key?`: The primary building key has not been set.
    - Set the primary building key (`K B <16 byte key>` on the CLI).
        - The `<16 byte key>` must be a sequence of 16 bytes as hexadecimal values, separated by spaces, e.g. `01 02 03 04 05 06 07 08 09 0a 0b 0c 0d 0e 0f`.
        - The key must never be reused as this may compromise the security of all previous and future messages.

### ?RX
- `auth <nodeID>`: A frame has been received but could not be authenticated.
    - Make sure the node is one that you wish to be associated with this hub.
    - Confirm that the primary building key is set and is the same on both the hub and the node.
    - Make sure the node ID is present in the node associations table on the hub (`A ?\n` on the CLI).