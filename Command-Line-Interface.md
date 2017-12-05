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