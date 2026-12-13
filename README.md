# The Fidgital

The Fidgital is a tactile electronic instrument combining physical
fidget objects, analogue sensors, Bela and Max/MSP to generate and
manipulate experimental sounds. This repository contains the Max patch
and Bela C++ code required to run the instrument.

## Requirements

### Hardware

-   Bela board (with power and USB connection to a computer).
-   Audio interface with an input suitable for the instrument's piezo
    sensor.
-   3.5 mm audio cable connecting the piezo output to the audio
    interface.
-   Force-sensitive resistor (FSR) connected to Bela analogue input 0.
-   Potentiometer connected to Bela analogue input 1.
-   The Fidgital instrument, or equivalent sensor and piezo connections.

### Software

-   Max 8.3 or later.
-   Bela software environment / IDE.
-   Auzzie Max package.
-   Data Knot Max package by Rodrigo Constanzo.

## Installation

### 1. Install the Max dependencies

The Max patch uses two external packages.

#### Auzzie

Download and install Auzzie, which provides the `REVERBER8R` and
`SDELAYR` effects used in the patch.

<https://cycling74.com/packages/auzzie>

#### Data Knot

Install Data Knot by Rodrigo Constanzo. This provides the `dk.onset~`
and Quantussy synthesis objects used by the patch.

You can install Data Knot through the Max Package Manager, or download
it from GitHub:

<https://github.com/rconstanzo/data-knot/releases>

After installing both packages, restart Max if necessary.

### 2. Set up the audio interface

Connect the piezo sensor's 3.5 mm output to an input on your audio
interface, then connect the interface to your computer.

In Max:

1.  Open the Audio Status window.
2.  Select your connected audio interface as the input device.
3.  Select your preferred audio output device (for example, your audio
    interface or computer speakers).
4.  Make sure the input channel connected to the piezo is enabled.

The patch uses Max's `adc~` object to receive the piezo signal. Check
that the selected input channel corresponds to the physical input you
are using.

### 3. Set up Bela

Connect the Bela board to your computer and open the Bela IDE.

Upload the C++ source code from this repository as a new Bela project.
Build and run the project using the Bela IDE.

The Bela code reads two analogue inputs:

  Bela input   Sensor          OSC address
  ------------ --------------- -------------
  Analogue 0   FSR             `/fsr`
  Analogue 1   Potentiometer   `/knob`

The sensor values are sent to Max using OSC over UDP:

-   **Port:** `7563`
-   **Destination IP:** `192.168.7.1`
-   **Message addresses:** `/fsr` and `/knob`

The computer and Bela must be connected so that Bela can send OSC
messages to the host computer at this address.

### 4. Open the Max patch

Open the `.maxpat` file included in this repository.

Make sure audio is switched on in Max (DSP enabled).

The patch receives the OSC messages from Bela on UDP port `7563`. The
`/fsr` and `/knob` messages are separated using the `route` object and
mapped to the relevant parameters in the synthesiser and effects.

Once the Bela project is running and the Max patch is open, the physical
controls should be active.

## Troubleshooting

### Max reports that an object cannot be found

Check that Auzzie and Data Knot have been installed correctly. In
particular, check that the `REVERBER8R`, `SDELAYR`, `dk.onset~` and
Quantussy objects are recognised by Max.

### No sound from the piezo sensor

Check that the audio interface is selected as Max's input device, that
the correct input channel is enabled, and that the piezo is connected
securely.

### The FSR or potentiometer does not control the patch

Check that the Bela project is running and that Bela is connected to the
computer. The OSC messages should be arriving on UDP port `7563`, using
the addresses `/fsr` and `/knob`.

### No audio output

Check that DSP is enabled in Max and that the correct audio output
device is selected.

## Credits and references

-   **Auzzie** -- John Gibson: <https://cycling74.com/packages/auzzie>
-   **Data Knot** -- Rodrigo Constanzo:
    <https://github.com/rconstanzo/data-knot>
-   **Bela** -- Bela Platform: <https://bela.io/>
