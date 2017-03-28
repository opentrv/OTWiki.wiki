# Securing and Pairing Devices
The Secure Stats Hub uses an encryption key to make sure that only your devices talk to each other, and your neighbour can't just take over control of your radiators and boiler. Also, the Hub will only talk to devices it's been told to trust, so the unique identifiers of the sensors need to be added to the Hub.

This guide assumes all the devices have been configured with compatible firmware, and you are comfortable connecting to them via a serial monitor.

## Setting the Master Encryption Key

Connect to the Secure Stats Hub on a serial monitor:

``` text
OpenTRV: board V0.2 REV11 2016/Nov/07 22:44:35
=F@21CC;T17 23 W255 0 F255 0 W255 0 F255 0;C5
=F@21CC;T17 23 W255 0 F255 0 W255 0 F255 0;C5
=F@21CC;T17 24 W255 0 F255 0 W255 0 F255 0;C5
```

Press [Enter], and the hub should start sending back `>` every two seconds or so to indicate it's waiting for commands. Note that all commands must be entered within a short time of one of these prompts appearing.

Set a master encryption key by sending the command `K B` followed by 16 pairs of hexadecimal characters separated by spaces:

`K B 68 ae ad b8 9b 8f 45 1e 36 a5 62 8a df 39 7a 3a`

The hub should respond to acknowledge the change:

``` text
>K B 68 ae ad b8 9b 8f 45 1e 36 a5 62 8a df 39 7a 3a
B set
OK
```

That step needs repeating on every sensor, so that everyone is using the same encryption key. If you do not, you will see failed connections from each sensor as they try to talk to the hub:

``` text
?RX auth C1 F8
```

At this point, as you connect to each sensor to set the key, it's worth making a note of the ID it reports when you connect, for example `8CD3878ACDCE86BB`. You'll need those to add them to the Hub.

## Pairing the Sensors with the Hub

Connect back to the serial monitor for the Secure Stats Hub now, and you should see some connection attempts from the sensors, which will fail because they've not been registered with the hub. I have two sensors here, so I'm seeing:

``` text
?RX auth C1 F8
?RX auth 8C D3
```

You can get a list of all registered sensors by sending `A ?`. Here's mine, with nothing registered yet.

``` text
>A ?
IDs:
OK
```

You can clear the list by sending `A *`:

``` text
>A *
Cleared
OK
```

Let's add a new node by sending `A` followed by the node's ID:

``` text
>A C1 F8 BE D8 A9 AA B8 C5
Index 0
OK
```

And this is my second node:

``` text
>A 8C D3 87 8A CD CE 86 BB
Index 1
OK
```

Now if we check the node list, we should see two registered nodes:

``` text
>A ?
IDs:
C1 F8 ... C5
8C D3 ... BB
OK
```

From now on, every few minutes, we should see some reports come in from the two nodes! The Sensors only report in every few minutes, so it might take a while to catch a whole bunch:

``` text

>

>

>
{"@":"C1F8BED8A9AAB8C5","+":7,"H|%":47,"T|C16":363,"O":2}

>
{"@":"8CD3878ACDCE86BB","+":9,"H|%":48,"L":4,"v|%":13}

>
```

The columns reported will vary, depending on what the sensor thinks is worth sending. That's something for [another article](Data-Formats)

# See Also

https://cis.uab.edu/saxena/docs/kstu-pmc.pdf

A comparative study of secure device pairing methods.

    ``Secure Device Pairing'' or ``Secure First Connect'' is the process of bootstrapping a secure channel between two previously unassociated devices over some (usually wireless) human-imperceptible communication channel. Absence of prior security context and common trust infrastructure open the door for the so-called Man-in-the-Middle and Evil Twin attacks. Mitigation of these attacks requires some level of user involvement in the device pairing process. Prior research yielded a number of technically sound methods relying on various auxiliary human-perceptible out-of-band channels, e.g., visual, acoustic and tactile. Such methods engage the user in authenticating information exchanged over the human-imperceptible channel, thus defending against MiTM attacks and forming the basis for secure pairing. 
