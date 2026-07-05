#if UNITY_IOS
using System.Runtime.InteropServices;

namespace UnityEngine.InputSystem.iOS.Extensions
{
    public class iOSKeyboard
    {
        [DllImport("__Internal")]
        private static extern void _iOSKeyboardInitialize();

        public static void Initialize()
        {
#if !UNITY_EDITOR
            _iOSKeyboardInitialize();
#endif
        }
    }
}
#endif