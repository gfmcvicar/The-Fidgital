
#include <Bela.h>
#include <libraries/OscSender/OscSender.h>

// Create OSC sender
OscSender oscSender;

// Runs once when Bela starts
bool setup(BelaContext *context, void *userData)
{
    // Send OSC to the computer on port 7563
    oscSender.setup(7563, "192.168.7.1");

    return true;
}

// Runs continuously while Bela is running
void render(BelaContext *context, void *userData)
{
    static float fsrValue = 0.0f;
    static float knobValue = 0.0f;
    static int count = 0;

    // Read analogue inputs 0 and 1
    for(unsigned int n = 0; n < context->analogFrames; n++)
    {
        fsrValue = analogRead(context, n, 0);
        knobValue = analogRead(context, n, 1);
    }

    // Send OSC every 20 milliseconds
    count += context->audioFrames;

    if(count >= context->audioSampleRate * 0.02)
    {
        count = 0;

        // Send FSR value
        oscSender.newMessage("/fsr")
            .add(fsrValue)
            .send();

        // Send knob value
        oscSender.newMessage("/knob")
            .add(knobValue)
            .send();
    }
}

// Runs when Bela stops
void cleanup(BelaContext *context, void *userData)
{
}
