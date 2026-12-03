# UK Train Departure Display 

## NOW UPDATED TO USE [Real Time Trains API](https://www.realtimetrains.co.uk/about/developer/) !!


This has been done because Transport API now has draconian usage limitations, the free tier is now down to 30 API calls a day from 1000! 

You can still use the Transport API but you will need a commercial agreement. 

A set of python scripts to display replica near real-time UK railway station departure data on SSD13xx style screens.
Uses the publicly available [Real Time Trains API](https://www.realtimetrains.co.uk/about/developer/) 

   * [Installation](#installation)
   * [Configuration](#configuration)
   * [Running](#running)

![](normal.gif)

## Installation

The project has been tested on Raspberry Pi OS 13 (Trixie), Python 3.13 and a 32-bit Raspberry Pi OS installation.

Clone the repository and enter its directory:

```bash
git clone https://github.com/TheMcBain92/UK-Train-Departure-Display.git
cd UK-Train-Departure-Display
```

Install the system packages needed for Python virtual environments and Raspberry Pi GPIO/SPI access:

```bash
sudo apt update
sudo apt install -y python3-venv python3-pip python3-rpi-lgpio
```

Enable SPI using `sudo raspi-config` (Interface Options -> SPI), then reboot if prompted. The user running the display must have permission to access SPI; on Raspberry Pi OS this normally means being a member of the `spi` group.

Create and activate a virtual environment:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

Install the Python dependencies:

```bash
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
python -m pip install rpi-lgpio
```

The `rpi-lgpio` package provides the `RPi.GPIO`-compatible interface used by Luma on current Raspberry Pi OS releases. Installing it in the virtual environment makes it available even when the environment does not expose system site-packages.

If you prefer to use the operating-system `python3-rpi-lgpio` package instead, create the virtual environment with `--system-site-packages` and omit the final `pip install rpi-lgpio` command.

Copy the sample configuration and edit it with your station code and your own RTT API token:

```bash
cp config.sample.json config.json
nano config.json
```

Keep `config.json` private. It contains your API token and is excluded from version control by `.gitignore`.

## Configuration 

Sign up for the [Real Time Trains API](https://api-portal.rtt.io) (requires a RTT unified login account), and get your API access token.

>The original api.rtt.io API (username / password) has been shut down, if you are upgrading from an older version replace `username` and `password` in your `config.json` with `token`.

You can still use the old transportAPI (fill in the details and change apiMethod to 'transport') as an alternative but you will either need to have a commercial agreement as the limits on API calls are now so small it is not pratical to use in a real time way. 

Copy `config.sample.json` to `config.json` and complete.

```javascript
{
    "journey": {
      "departureStation": "",
	  "outOfHoursName": "",
      "destinationStation": null,
      "stationAbbr": {
        "International": "Intl."
      }
    },
    "refreshTime": 180,
    "transportApi": {
      "appId": "",
      "apiKey": "",
      "operatingHours": "0-23"
    },
    "rttApi":{
        "token": "",
        "operatingHours": "6-23"
      },
      "apiMethod": "rtt"    
  }
```
### General Settings

`refreshTime` - how frequently it asks for new data from the chosen api, there will be two api calls each time this time elapses, be aware the free tier of transport api (not used by default) has 30 calls a day.

### Journey Settings

`departureStation` - the [short code](https://www.nationalrail.co.uk/stations_destinations/48541.aspx) for the starting station

`outOfHoursName` - Sets the what to display on the screen when 'Out of Hours'. See operating Hours.

`destinationStation` - the optional [short code](https://www.nationalrail.co.uk/stations_destinations/48541.aspx) for the destination station 

`stationAbbr` - a list of words and their abbreviations that can be used to shorten station names, useful for small displays. 

### Real Time Trains API Settings (Default)

`token` - your real time trains API access token, keep this private and never commit your `config.json`

`operating hours` - the range of hours you wish the display to actively request train times, check the rate limits for your token on the API portal.

### Transport API Settings (DONT USE)

`appId` - your transport api application ID

`apiKey` - your transport api key

`operating hours` - the range of hours you wish the display to actively request train times, be aware the free tier API has a limit of 1000 calls a day.

### Setting The Live API

`apiMethod` - By default this is set to 'rtt' to use the Real Time Trains API, to chnage to the transport api set this to 'transport' 

## Running

There is an example run.sh script in the root directory that will start the application and attempt to talk to a SSD1322 display via SPI. 
You will need to adjust this to suit your own requirements

For example 

Change the `--display` flag to alter the output mechanism (a list of options can be found in this README: https://github.com/rm-hull/luma.examples). Use `capture` to save to images, and `pygame` to run a visual emulator.

Pass `--interface spi` if you are using SPI to communicate with your screen. Otherwise, the default of `i2c` should suffice.

```bash
./run.sh
```

Alternatively, with the virtual environment activated:

```bash
python ./src/main.py --display ssd1322 --width 256 --height 64 --interface spi --mode 1 --rotate 2
```

## Example Output

### Normal Operating Hours
![](normal.gif)
### Out Of Hours / No Trains
![](outofhours.gif)

## Video demo

Chris Hutchinson tweeted a video demo of the original software running on a real device: https://twitter.com/chrishutchinson/status/1136743837244768257 I will update this with a video of the modified version at some point in the future.

## Thanks

A big thanks to Chris Hutchinson who originally built this code! He can be found on GitHub at https://github.com/chrishutchinson/

The fonts used were painstakingly put together by `DanielHartUK` and can be found on GitHub at https://github.com/DanielHartUK/Dot-Matrix-Typeface - A huge thanks for making that resource available!
