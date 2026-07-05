#if UNITY_IOS
using System.Runtime.InteropServices;
using AOT;

namespace UnityEngine.InputSystem.iOS.Extensions
{
    public class iOSCursor
    {
        private delegate void OnPointerLockStateChangedDelegate(bool locked);

        [StructLayout(LayoutKind.Sequential)]
        private struct iOSCursorCallbacks
        {
            internal OnPointerLockStateChangedDelegate onPointerLockStateChanged;
        }

        [DllImport("__Internal")]
        private static extern void _iOSCursorInitialize(ref iOSCursorCallbacks callbacks);

        [DllImport("__Internal")]
        private static extern void _iOSCursorSetPrefersPointerLocked(bool locked);

        private static bool s_Locked = false;

        public static void Initialize()
        {
#if !UNITY_EDITOR
            var callbacks = new iOSCursorCallbacks();
            callbacks.onPointerLockStateChanged = OnPointerLockStateChanged;
            _iOSCursorInitialize(ref callbacks);
#endif
        }

        [MonoPInvokeCallback(typeof(OnPointerLockStateChangedDelegate))]
        private static void OnPointerLockStateChanged(bool locked)
        {
            s_Locked = locked;
        }

        public static CursorLockMode lockState
        {
            get
            {
                return s_Locked ? CursorLockMode.Locked : CursorLockMode.None;
            }
            set
            {
                // do nothing       
            }
        }

        public static bool visible
        {
            get
            {
                return !s_Locked; 
            }
            set
            {
#if !UNITY_EDITOR
                _iOSCursorSetPrefersPointerLocked(!value);
#endif
            }
        }
    }
}
#endif