All files used for this can be found [here](https://github.com/opentrv/OpenTRV-docs/tree/master/docs/SDR)

# Aim
Use cheap SDR dongles with OSS for ISM band radio development.
Using:
- rtl-sdr (rt2823 DVB-T dongle).
- GNU-Radio
- Gqrx
- librtlsdr

# Setup
Setup was fairly painless. Just go to relevant websites, install dependencies and compile and install various components.
- http://gqrx.dk/download
- http://osmocom.org/projects/sdr/wiki/rtl-sdr

Only pitfall:
Newer Linux kernels come with a DVB driver module for the rtl2823. This needed to be blacklisted in order for the sdr driver to load.
Following steps were tested on Ubuntu 16.10 and require super user:
1. Create a file in /etc/modprobe.d called ```blacklist-dvb.conf```
2. Add the following to blacklist all dvb modules for the rtl2832:
```
blacklist dvb_usb_rtl28xxu
blacklist rtl2832
```
3. If the rtl-sdr is plugged in, unplug and replug.

# Use
## RTL-SDR
- Max reliable sampling rate is apparently 2.4 Mbps.
- Min frequency it works at is 24 MHz.

## Gqrx
- Fairly straight forward.
- Good quickly inspecting the spectrum and making recordings.
- Tips:
    - Main frequency display above FFT sets the sampling centre frequency.
    - Configure sample rate in ```File>I/O Devices```
    - Make recordings with ```Tools>I/Q recorder``` or shortcut CTRL+I
    - Set gain in ```Input Controls``` tab on the right pane. AGC was not particularly helpful in practice.
    - In ```FFT Settings```
        - Set FFT size.
        - Set refresh rate and timespan. Setting timespan to a different value and setting it back to Auto recalculates the displayed resolution.
        - Peak Hold and Detect buttons
    - ```Reciever Options``` lets you use various demodulation options to listen to signals. Good for finding packets that are too short to be reliably shown on the fft/waterfall plot.

## GNU Radio
- Using the GRC. Haven't looked into the API at all.
- Apparently too new and moving too quickly for good docs.
- Some tutorials:
    - https://wiki.gnuradio.org/index.php/Guided_Tutorials
    - https://lists.gnu.org/archive/html/discuss-gnuradio/2015-07/pdfisIxZfvdtb.pdf
    - http://www.csun.edu/~skatz/katzpage/sdr_project/sdrproject.html
    - https://nccgroup.github.io/RFTM/fsk_receiver.html
    - https://oshearesearch.com/index.php/2015/05/31/building-a-burst-fsk-modem-in-gnu-radio-with-message-lambda-blocks-and-eventstream/
    - 

### Decoding OOK (e.g. FS20 protocol)
#### Basic Process
On-Off-Keying switches the transmitter on and off to indicate a symbol. Therefore, we want to find the magnitude of the  envelope of the signal and extract bits from that.
The basic process is:
- Filter around the frequency of our signal to reject out of band noise.
- Optionally reject anything below a minimum signal level (squelch the signal).
- Detect the envelope of the signal.
- Convert this envelope into a bit stream that is at the same rate as our signal data rate by discarding (decimating) samples that fall within the same symbol.
- Find the starting preamble/sync word and pack the bit stream into bytes.

#### GRC process
1. Use ```Throttle``` if using ```File Source``` with a GUI sink to save on CPU usage.
1. ```Low Pass Filter``` and optionally ```Power Squelch``` to clean up signal.
1. Extract bits:
    - Do something with ```Complex to Mag^2```... I think this is the envelope detection stage.
    - Decimate down to symbol rate with ```Keep 1 in N```. Calculation is ```samp_rate / data_rate```
    - Schmitt trigger to extract bits with ```Threshold```. Use the GUI sinks to find appropriate values.
    - Convert to bytes with ```Float To Char```
1. Correlate bit stream to preamble/sync word:
    - Use a ```Tag Object``` to hold the tag. Set the Key to something useful.
    - Use ```Correlate Access Code - Tag``` to find the preamble. Note: ```Correlate Access Code - Tag Stream``` may be better.
        - ```Access Code``` is the code to correlate to and must represented in binary.
        - ```Threshold``` is the maximum number of bit-errors allowed in a match.
        - ```Tag Name``` is the key value defined for the ```Tag Object```
    - Use ```Tagged Stream Align``` to align the stream. This allows us to correctly align our bits into bytes.
1. Pack the bit stream into bytes with ```Unpacked to Packed```
    - ```Bits per Chunk``` should be 1.
    - ```Endianness``` depends on the radio protocol. For the FS20 protocol on the RFM23B, I used MSB (Most Significant Bit sent first).
1. Output to a file using ```File Sink```
1. The file should be readable with cat or xxd.

### Decoding 2GFSK (e.g. OpenTRV Fast Frames)
#### Basic Process
2 Frequency Shift Keying (2FSK) shifts between two frequencies to indicate the symbol.
2GFSK is an extension of this that filters the frequency transitions in 2FSK to minimise the signal bandwidth.
In order to extract the signal we need to:
- Filter around the frequency of our signal to reject out of band noise.
- Find the phase deviation with a quadrature demodulator (see [this](http://www.eetimes.com/document.asp?doc_id=1275839))
- Decode the bits from the result... 

#### In GRC
Have not worked out how to extract bits, but can see the packet on the ```WX GUI Scope Sink``` utility.
```
Source => Low Pass Filter |=> Complex to Mag^2 => Multiply Const (x100) =>| WX GUI Scope Sink
                          |=>           Quadrature Demodulator          =>|
```
- The LPF rejects anything outside our frequency band of interest. As my SDR was already centred on the signal, I filtered at 60 kHz as that was where the majority of the signal power was in the waterfall plot.
- The top path provides a trigger signal (based on the received signal power) for the scope which is used to sync the scope to the packets. The ```Multiply Const``` block is used to give a large value, as the Scope cannot individually scale the input channels.
- The bottom path demodulates the signal.

To calculate the Quadrature Demodulator gain:
```
Gain = samp_rate/(2*math.pi*fsk_deviation_hz/8.0) (This equation is given by default in the block)
Gain = 106.288
- samp_rate = 2.4e6 (sample rate of my SDR)
- fsk_deviation_hz = 28750 (frequency deviation setting for our fast frames)
``` 

The packets are visible by inspection assuming the scope is set up properly.
<example pic>

Unfortunately I have not yet worked out how to actually decode the packets and get something useful out of them.
- The general consensus seems to be to use clock recovery to extract the symbols in the signal, but I have not got it to work.
- ```Polyphase Clock Recovery``` along with the ```Bit Slicer``` is suggested [here](http://stackoverflow.com/questions/36251856/gfsk-demodulation-with-xlating-filter-in-gnu-radio), but I have yet to find anything I can understand on how to actually use it.
