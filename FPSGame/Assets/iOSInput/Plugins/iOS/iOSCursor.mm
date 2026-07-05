#include "UnityAppController.h"
#include "UI/UnityViewControllerBase.h"

typedef void (*OnPointerLockStateChanged) (bool locked);

struct iOSCursorCallbacks
{
    OnPointerLockStateChanged onPointerLockStateChanged;
};

static iOSCursorCallbacks s_Callbacks;
static bool s_PrefersPointerLocked = false;

@implementation UnityViewControllerBase (PointerLock)

- (BOOL)prefersPointerLocked
{
    return s_PrefersPointerLocked;
}

@end

extern "C" void _iOSCursorInitialize(iOSCursorCallbacks* callbacks)
{
    s_Callbacks = *callbacks;

    [[NSNotificationCenter defaultCenter] addObserverForName:UIPointerLockStateDidChangeNotification
                                                      object:nil
                                                       queue:[NSOperationQueue mainQueue]
                                                  usingBlock:^(NSNotification* notification) {

        UIWindowScene* scene = notification.userInfo[UIPointerLockStateSceneUserInfoKey];
        BOOL locked = scene.pointerLockState.locked;
        s_Callbacks.onPointerLockStateChanged(locked);
    }];
}

extern "C" void _iOSCursorSetPrefersPointerLocked(bool locked)
{
    s_PrefersPointerLocked = locked;
    [UnityGetGLViewController() setNeedsUpdateOfPrefersPointerLocked];
}

extern "C" bool _iOSCursorIsPointerLocked()
{
    UIView* view = UnityGetGLView();
    return view.window.windowScene.pointerLockState.locked;
}
