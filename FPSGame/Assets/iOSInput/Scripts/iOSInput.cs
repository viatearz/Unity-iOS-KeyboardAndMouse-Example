namespace UnityEngine.InputSystem.iOS.Extensions
{
    public class iOSInput : MonoBehaviour
    {
        private static bool s_Initialized;

        public static void Initialize()
        {
            if (s_Initialized)
                return;

            s_Initialized = true;

#if UNITY_IOS && !UNITY_EDITOR
            iOSKeyboard.Initialize();
            iOSMouse.Initialize();
            iOSCursor.Initialize();
#endif
        }

        void Awake()
        {
            Initialize();
        }
    }
}