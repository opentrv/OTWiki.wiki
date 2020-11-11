Summary of the command line interface available on OpenTRV devices.
- Note that not all commands/outputs are available on all devices.
- Links to more detailed information are provided, where available.
- This document is not complete or exhaustive.

The CLI prompt is a `>` and there is then limited time to enter the full command terminated by RETURN else any input is dropped.  This allows the device to maintain a regular 2s sleep/wake pattern and other regular activities such as sampling sensors.

# Generic commands

In response to the `>` prompt, immediately enter the entire command without pausing terminated with RETURN.  For example, using the line entry feature in the Arduino IDE monitor, or with copy and paste of the entire command from elsewhere in a terminal program such as screen.

As a trivial case, in response to `>` enter `E` `RETURN` to exit the CLI!

The CLI itself is not case-sensitive, and none of the current command are, so hex can be entered as eg `ab` or `AB` and the above exit command as `e`.

| Command |  Description |
| --- | :--- |
| `E` | Exit the CLI; hit/send RETURN to wake it up again. |

# Secure Pairing
| Command |  Description |
| --- | :--- |
| `K B ...` | Set a new encryption key. `...` should be a sequence of 16 bytes written as hexadecimal, separated by spaces, eg `K B FA AF FA AF FA AF FA AF FA AF FA AF FA AF FA AF`. |
| `K B *` | Clear the encryption key, if set. |
| `A ...` | Add a node association. `...` should be the ID of the node to be associated with this device, eg `A FA AF FA AF FA AF FA AF`. It should be 8 bytes and written as hexadecimal, separated by spaces. Up to 8 associations may be stored on V0p2 devices. |
| `A *` | Clear all associated node IDs. |
| `A ?` |  Print a list of associated node IDs. Will print the first two and last byte of each node ID in hexadecimal. |
| `I` | To show the device's ID. |
| `I ...` | To set the device's ID, where allowed, eg `I FA AF FA AF FA AF FA AF`. |

For more information, see [Pairing Devices](https://github.com/opentrv/OTWiki/wiki/Pairing-Devices)

# Warnings and Errors
Tokens beginning with `?` are warnings and those beginning with  `!` are errors.
Some tokens will be followed by additional information. These will be indicated by an `...`

## Main warnings:
| Warning | Explanation | Solution |
| --- | :--- | :--- |
| `!SH` | Possible stack overflow. |  |
| `!TX ...` | TX failure | See Additional Info below. |
| `!r2` | Secondary radio failure |  |
| `?BD` | Boiler driver is not being updated. | Make sure remoteCallForHeatRX() is called in main loop. |
| `?RX ...` | RX of a frame failed |  |

## Additional Info:
### !TX
- `key`: The primary building key has not been set. See [Pairing Devices](https://github.com/opentrv/OTWiki/wiki/Pairing-Devices)
- `enc`: Frame created but could not be encrypted. 

### ?RX
- `auth <nodeID>`: A frame has been received but could not be authenticated.
    - Make sure the node is one that you wish to be associated with this hub.
    - Confirm that the primary building key is set and is the same on both the hub and the node.
    - Make sure the node ID is present in the node associations table on the hub (`A ?\n` on the CLI).
    - See [Pairing Devices](https://github.com/opentrv/OTWiki/wiki/Pairing-Devices) for more information.

# See Also
- [Pairing Devices](https://github.com/opentrv/OTWiki/wiki/Pairing-Devices) for a guide to securely pairing OpenTRV devices.