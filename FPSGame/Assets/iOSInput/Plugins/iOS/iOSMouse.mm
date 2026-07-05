#import <GameController/GameController.h>

typedef void (*OnMouseConnected)();
typedef void (*OnMouseButtonStateChanged)(int buttonNumber, bool pressed);
typedef void (*OnMouseScrollValueChanged)(float deltaX, float deltaY);
typedef void (*OnMouseMoved)(float deltaX, float deltaY);

struct iOSMouseCallbacks
{
    OnMouseConnected onMouseConnected;
    OnMouseButtonStateChanged onMouseButtonStateChanged;
    OnMouseScrollValueChanged onMouseScrollValueChanged;
    OnMouseMoved onMouseMoved;
};

static iOSMouseCallbacks s_Callbacks;

static void OnGCMouseConnected(GCMouse* mouse)
{
    s_Callbacks.onMouseConnected();

    mouse.mouseInput.leftButton.pressedChangedHandler = ^(GCControllerButtonInput* button, float value, BOOL pressed) {
        s_Callbacks.onMouseButtonStateChanged(0, pressed);
    };

    mouse.mouseInput.rightButton.pressedChangedHandler = ^(GCControllerButtonInput* button, float value, BOOL pressed) {
        s_Callbacks.onMouseButtonStateChanged(1, pressed);
    };

    mouse.mouseInput.middleButton.pressedChangedHandler = ^(GCControllerButtonInput* button, float value, BOOL pressed) {
        s_Callbacks.onMouseButtonStateChanged(2, pressed);
    };

    NSArray<GCDeviceButtonInput*>* auxButtons = mouse.mouseInput.auxiliaryButtons;
    for (NSUInteger i = 0; i < auxButtons.count; i++) {
        auxButtons[i].pressedChangedHandler = ^(GCControllerButtonInput* button, float value, BOOL pressed) {
            s_Callbacks.onMouseButtonStateChanged((int)i + 3, pressed);
        };
    }

    mouse.mouseInput.scroll.valueChangedHandler = ^(GCControllerDirectionPad* dpad, float xValue, float yValue) {
        s_Callbacks.onMouseScrollValueChanged(xValue, yValue);
    };

    mouse.mouseInput.mouseMovedHandler = ^(GCMouseInput* mouse, float deltaX, float deltaY) {
        s_Callbacks.onMouseMoved(deltaX, deltaY);
    };
}

extern "C" void _iOSMouseInitialize(iOSMouseCallbacks* callbacks)
{
    s_Callbacks = *callbacks;
 
    [[NSNotificationCenter defaultCenter] addObserverForName:GCMouseDidConnectNotification
                                                      object:nil
                                                       queue:[NSOperationQueue mainQueue]
                                                  usingBlock:^(NSNotification* notification) {
        OnGCMouseConnected(notification.object);
    }];

    for (GCMouse* mouse in GCMouse.mice)
    {
        OnGCMouseConnected(mouse);
    }
}
