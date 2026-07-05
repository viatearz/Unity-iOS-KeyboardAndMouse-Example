#if UNITY_IOS
using System.Runtime.InteropServices;
using AOT;
using UnityEngine.InputSystem.LowLevel;

namespace UnityEngine.InputSystem.iOS.Extensions
{
    public class iOSMouse
    {
        private delegate void MouseConnectedDelegate();
        private delegate void MouseButtonStateChangedDelegate(int buttonNumber, bool pressed);
        private delegate void MouseScrollValueChangedDelegate(float deltaX, float deltaY);
        private delegate void MouseMovedDelegate(float deltaX, float deltaY);

        [StructLayout(LayoutKind.Sequential)]
        private struct iOSMouseCallbacks
        {
            internal MouseConnectedDelegate onMouseConnected;
            internal MouseButtonStateChangedDelegate onMouseButtonStateChanged;
            internal MouseScrollValueChangedDelegate onMouseScrollValueChanged;
            internal MouseMovedDelegate onMouseMoved;
        }

        [DllImport("__Internal")]
        private static extern void _iOSMouseInitialize(ref iOSMouseCallbacks callbacks);

        private static Mouse s_Mouse;
        private static bool s_LeftMouseButtonPressed = false;
        private static bool s_RightMouseButtonPressed = false;
        private static bool s_MiddleMouseButtonPressed = false;
        private static Vector2 s_MouseScrollDelta = Vector2.zero;
        private static Vector2 s_MouseMoveDelta = Vector2.zero;

        public static void Initialize()
        {
#if !UNITY_EDITOR
            var callbacks = new iOSMouseCallbacks();
            callbacks.onMouseConnected = OnMouseConnected;
            callbacks.onMouseButtonStateChanged = OnMouseButtonStateChanged;
            callbacks.onMouseScrollValueChanged = OnMouseScrollValueChanged;
            callbacks.onMouseMoved = OnMouseMoved;
            _iOSMouseInitialize(ref callbacks);
#endif
        }

        [MonoPInvokeCallback(typeof(MouseConnectedDelegate))]
        private static void OnMouseConnected()
        {
            if (s_Mouse != null)
                return;
    
            s_Mouse = (Mouse)InputSystem.AddDevice("Mouse");

            InputSystem.onAfterUpdate += OnAfterInputUpdate;
        }

        [MonoPInvokeCallback(typeof(MouseButtonStateChangedDelegate))]
        private static void OnMouseButtonStateChanged(int buttonNumber, bool pressed)
        {
            if (buttonNumber == 0)
                s_LeftMouseButtonPressed = pressed;
            else if (buttonNumber == 1)
                s_RightMouseButtonPressed = pressed;
            else if (buttonNumber == 2)
                s_MiddleMouseButtonPressed = pressed;
        }

        [MonoPInvokeCallback(typeof(MouseScrollValueChangedDelegate))]
        private static void OnMouseScrollValueChanged(float deltaX, float deltaY)
        {
            s_MouseScrollDelta.y += deltaY;
        }

        [MonoPInvokeCallback(typeof(MouseMovedDelegate))]
        private static void OnMouseMoved(float deltaX, float deltaY)
        {
            s_MouseMoveDelta.x += deltaX;
            s_MouseMoveDelta.y += deltaY;
        }

        private static void OnAfterInputUpdate()
        {
            s_Mouse.CopyState<MouseState>(out var mouseState);
            mouseState.WithButton(MouseButton.Left, s_LeftMouseButtonPressed);
            mouseState.WithButton(MouseButton.Right, s_RightMouseButtonPressed);
            mouseState.WithButton(MouseButton.Middle, s_MiddleMouseButtonPressed);
            mouseState.scroll = s_MouseScrollDelta;
            mouseState.delta = s_MouseMoveDelta;
            InputState.Change(s_Mouse, mouseState);

            // Reset values
            s_MouseScrollDelta = Vector2.zero;
            s_MouseMoveDelta = Vector2.zero;
        }
    }
}
#endif