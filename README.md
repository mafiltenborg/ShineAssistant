<!-- boardrepo-badge:v1 -->
[![View on BoardRepo](https://boardrepo.com/badge/github.svg?v=2)](https://boardrepo.com/b/6f306820-acc4-4aef-8e22-920ab4c59a56?ref=github-readme)
<!-- /boardrepo-badge:v1 -->

# ShineAssistant (hardware + firmware)
Your way to solar inverter production data without the cloud-stuff!

## Audience
Owners of Growatt 1-3000-s solar inverters who want to integrate to Home Assistant or other local monitoring solutions, rather than relying on Growatt's cloud services.

## Function
This device extracts loads of runtime data from the growatt inverters' modbus-interface and makes it available in several ways; I'll be focusing on the MQTT-approach, but there's also a simple UI, http JSON and a 'Prometheus Scrape Endpoint' to work with as well as some debug data.
* <http://your-ip> is the UI; Runtime data, setup incl. MQTT and firmware update are here.
* <http://your-ip/uiStatus> holds JSON formatted data in a nice visual presentation.
* \http://your-ip/status> holds raw JSON data
* <http://your-ip/metrics> holds the Prometheus formatted data.
* <http://your-ip/debug> offers connection/state debug info to help you get things going.

## What you get
Insight into the life of your solar energy solution. What, how much, when and possibly also a little bit of the 'why'. 
Knowledge is power!  So you get power. It's on you to use it wisely.

## How you get it
### Build the hardware
This is the place for the hardware. Schematics, BOM and all the usual stuff is there for you to poke at. I use KiCAD, and PCBs can be ordered from the gerbers it produces. <https://jlcpcb.com> will readily produce and send the nicest boards at reasonable prices. See building instructions at the bottom of this page.
### Compile the firmware
Have a look at <https://github.com/mafiltenborg/openinvertergatewaySA> where the fully customized firmware matching the hardware you find here is located. This is not my invention; other smart people have done the heavy lifting, and all I did was tweak and adapt. Still, you'll have to setup camp with PlatformIO and jump through a number of hoops to get at the firmware.
### Print the case
I use OpenSCAD. Luckily, it's free for all, so get cracking and produce .stl-files for your own slicer. You'll likely have to tweak things a bit, as all printers are a little unique.
### And finally
Asssemble, setup device and finally apply your data extraction scheme as you see fit.

No, I won't sell you a ready made device. I also won't come around and install it. This is DIY, and for obvious reasons DIY-as-a-Service (DIYaaS) does not exist.

## How you use it
That's entirely up to you. Over time, I'll show a couple of examples here, hoping to inspire punters. But like with everything else in this project, it's up to you to assemble the 'virtual LEGO blocks' your own way.
# Building instructions
The board is designed with hand-solder friendly components wherever possible. The only 'difficult' component will be U2, the RS232 interface chip. Use a very fine-tipped soldering iron, flux (I use a marker-type) + a thin solder strand (0.38mm/0.015") and you'll be fine. Finish the top side first, beginning with the smallest components.
The tab on U4 will require a bigger soldering iron as it's designed to wick away heat from the chip.
To mount the radio module I recommend using a set of female headers on the baseboard + male headers on the module. That's because you can't program the module using USB if it's soldered-in - the USB shares pins with UART. Besides; this lets you reuse/replace the radio module easily, should that become necessary.
