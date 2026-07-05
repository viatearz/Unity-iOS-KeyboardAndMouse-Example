#include "Unity/UnityInterface.h"
#import "UnityView.h"
#import "UI/Keyboard.h"
#import <GameController/GameController.h>

@implementation UnityView (iOSKeyboard)

- (void)pressesBegan:(NSSet<UIPress*>*)presses withEvent:(UIEvent*)event
{
    // Consume key events to avoid the beep sound
}

@end

static int TranslateGCKeyCodeToUnityKeyCode(GCKeyCode keyCode)
{
    int code = 0;

    if (keyCode == GCKeyCodeKeyA) { code = 'a'; }
    else if (keyCode == GCKeyCodeKeyB) { code = 'b'; }
    else if (keyCode == GCKeyCodeKeyC) { code = 'c'; }
    else if (keyCode == GCKeyCodeKeyD) { code = 'd'; }
    else if (keyCode == GCKeyCodeKeyE) { code = 'e'; }
    else if (keyCode == GCKeyCodeKeyF) { code = 'f'; }
    else if (keyCode == GCKeyCodeKeyG) { code = 'g'; }
    else if (keyCode == GCKeyCodeKeyH) { code = 'h'; }
    else if (keyCode == GCKeyCodeKeyI) { code = 'i'; }
    else if (keyCode == GCKeyCodeKeyJ) { code = 'j'; }
    else if (keyCode == GCKeyCodeKeyK) { code = 'k'; }
    else if (keyCode == GCKeyCodeKeyL) { code = 'l'; }
    else if (keyCode == GCKeyCodeKeyM) { code = 'm'; }
    else if (keyCode == GCKeyCodeKeyN) { code = 'n'; }
    else if (keyCode == GCKeyCodeKeyO) { code = 'o'; }
    else if (keyCode == GCKeyCodeKeyP) { code = 'p'; }
    else if (keyCode == GCKeyCodeKeyQ) { code = 'q'; }
    else if (keyCode == GCKeyCodeKeyR) { code = 'r'; }
    else if (keyCode == GCKeyCodeKeyS) { code = 's'; }
    else if (keyCode == GCKeyCodeKeyT) { code = 't'; }
    else if (keyCode == GCKeyCodeKeyU) { code = 'u'; }
    else if (keyCode == GCKeyCodeKeyV) { code = 'v'; }
    else if (keyCode == GCKeyCodeKeyW) { code = 'w'; }
    else if (keyCode == GCKeyCodeKeyX) { code = 'x'; }
    else if (keyCode == GCKeyCodeKeyY) { code = 'y'; }
    else if (keyCode == GCKeyCodeKeyZ) { code = 'z'; }
    else if (keyCode == GCKeyCodeOne) { code = '1'; }
    else if (keyCode == GCKeyCodeTwo) { code = '2'; }
    else if (keyCode == GCKeyCodeThree) { code = '3'; }
    else if (keyCode == GCKeyCodeFour) { code = '4'; }
    else if (keyCode == GCKeyCodeFive) { code = '5'; }
    else if (keyCode == GCKeyCodeSix) { code = '6'; }
    else if (keyCode == GCKeyCodeSeven) { code = '7'; }
    else if (keyCode == GCKeyCodeEight) { code = '8'; }
    else if (keyCode == GCKeyCodeNine) { code = '9'; }
    else if (keyCode == GCKeyCodeZero) { code = '0'; }
    else if (keyCode == GCKeyCodeReturnOrEnter) { code = '\r'; }
    else if (keyCode == GCKeyCodeEscape) { code = 27; }
    else if (keyCode == GCKeyCodeDeleteOrBackspace) { code = '\b'; }
    else if (keyCode == GCKeyCodeTab) { code = '\t'; }
    else if (keyCode == GCKeyCodeSpacebar) { code = ' '; }
    else if (keyCode == GCKeyCodeHyphen) { code = '-'; }
    else if (keyCode == GCKeyCodeEqualSign) { code = '='; }
    else if (keyCode == GCKeyCodeOpenBracket) { code = '['; }
    else if (keyCode == GCKeyCodeCloseBracket) { code = ']'; }
    else if (keyCode == GCKeyCodeBackslash) { code = '\\'; }
    else if (keyCode == GCKeyCodeSemicolon) { code = ';'; }
    else if (keyCode == GCKeyCodeQuote) { code = '\''; }
    else if (keyCode == GCKeyCodeGraveAccentAndTilde) { code = '`'; }
    else if (keyCode == GCKeyCodeComma) { code = ','; }
    else if (keyCode == GCKeyCodePeriod) { code = '.'; }
    else if (keyCode == GCKeyCodeSlash) { code = '/'; }
    else if (keyCode == GCKeyCodeCapsLock) { code = UnityStringToKey("caps lock"); }
    else if (keyCode == GCKeyCodeLeftShift) { code = UnityStringToKey("left shift"); }
    else if (keyCode == GCKeyCodeRightShift) { code = UnityStringToKey("right shift"); }
    else if (keyCode == GCKeyCodeLeftControl) { code = UnityStringToKey("left ctrl"); }
    else if (keyCode == GCKeyCodeRightControl) { code = UnityStringToKey("right ctrl"); }
    else if (keyCode == GCKeyCodeLeftAlt) { code = UnityStringToKey("left alt"); }
    else if (keyCode == GCKeyCodeRightAlt) { code = UnityStringToKey("right alt"); }
    else if (keyCode == GCKeyCodeLeftGUI) { code = UnityStringToKey("left cmd"); }
    else if (keyCode == GCKeyCodeRightGUI) { code = UnityStringToKey("right cmd"); }
    else if (keyCode == GCKeyCodeUpArrow) { code = UnityStringToKey("up"); }
    else if (keyCode == GCKeyCodeDownArrow) { code = UnityStringToKey("down"); }
    else if (keyCode == GCKeyCodeRightArrow) { code = UnityStringToKey("right"); }
    else if (keyCode == GCKeyCodeLeftArrow) { code = UnityStringToKey("left"); }
    else if (keyCode == GCKeyCodePageUp) { code = UnityStringToKey("page up"); }
    else if (keyCode == GCKeyCodePageDown) { code = UnityStringToKey("page down"); }
    else if (keyCode == GCKeyCodeF1) { code = UnityStringToKey("f1"); }
    else if (keyCode == GCKeyCodeF2) { code = UnityStringToKey("f2"); }
    else if (keyCode == GCKeyCodeF3) { code = UnityStringToKey("f3"); }
    else if (keyCode == GCKeyCodeF4) { code = UnityStringToKey("f4"); }
    else if (keyCode == GCKeyCodeF5) { code = UnityStringToKey("f5"); }
    else if (keyCode == GCKeyCodeF6) { code = UnityStringToKey("f6"); }
    else if (keyCode == GCKeyCodeF7) { code = UnityStringToKey("f7"); }
    else if (keyCode == GCKeyCodeF8) { code = UnityStringToKey("f8"); }
    else if (keyCode == GCKeyCodeF9) { code = UnityStringToKey("f9"); }
    else if (keyCode == GCKeyCodeF10) { code = UnityStringToKey("f10"); }
    else if (keyCode == GCKeyCodeF11) { code = UnityStringToKey("f11"); }
    else if (keyCode == GCKeyCodeF12) { code = UnityStringToKey("f12"); }

    return code;
}

static void OnGCKeyboardConnected(GCKeyboard* keyboard)
{
    keyboard.keyboardInput.keyChangedHandler = ^(GCKeyboardInput* keyboard, GCControllerButtonInput* key, GCKeyCode keyCode, BOOL pressed) {
        if ([[KeyboardDelegate Instance] status] == Visible)
            return;

        int code = TranslateGCKeyCodeToUnityKeyCode(keyCode);

        UnitySetKeyboardKeyState(code, pressed);
    };
}

extern "C" void _iOSKeyboardInitialize()
{
    [[NSNotificationCenter defaultCenter] addObserverForName:GCKeyboardDidConnectNotification
                                                      object:nil
                                                       queue:[NSOperationQueue mainQueue]
                                                  usingBlock:^(NSNotification* notification) {    
        OnGCKeyboardConnected(notification.object);
    }];

    if (GCKeyboard.coalescedKeyboard)
    {
        OnGCKeyboardConnected(GCKeyboard.coalescedKeyboard);
    }
}
