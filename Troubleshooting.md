## Arduino IDE

* Error: `An error occurred while uploading the sketch`
  * Scenario: Uploading an Arduino sketch via the [[bootloader|ATMEGA-firmware-programming]]
    * Reason: This may be due to a [known compatibility issue](https://forum.myradbot.com/t/an-error-occurred-while-uploading-the-sketch-using-serial-cable/68/2?u=andy_joiner) with the Arduino IDE when verifying the upload.
    * Verify: Enable verbose output during upload:
      * In the Arduino IDE: File > Preferences > Show verbose output during > upload
      * Try the upload again
      * Confirm that the issue happens during the verify, e.g.
        * `Reading | ##############################An error occurred while uploading the sketch`
     
## Python

* Error `ImportError: No module named serial`
  * Reason: The python serial library is missing
    * Python2 fix: `sudo apt-get install python-serial`

* "Error: The file/path provided (app) does not appear to exist.  Please verify the path is correct.  If app is not on PYTHONPATH, ensure the extension is .py"
  * Context: Running a python flask app
    * Investigate: Run your app script directly from python for more for more information (could be a missing library), e.g. 
      * Python2: `python app.py`
      * Python3: `python3 app.py`
 
## Serial console

* `!r2` printed on the serial console within a couple of seconds of a v0p2 board booting, followed by rapid red flashing LED
  * Context: REV8 board running REV10 code (CONFIG_REV10_SECURE_BHR)
    * Reason: CONFIG_REV10_SECURE_BHR is expecting a GSM module, but can't find it, so panics.
    * Resolution: Use a more appropriate build config for the board