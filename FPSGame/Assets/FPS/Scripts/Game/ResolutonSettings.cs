using UnityEngine;

namespace Unity.FPS.Game
{
    public class ResolutonSettings : MonoBehaviour
    {
        public int height = 1080;

        void Awake()
        {
            float aspect = (float)Screen.width / Screen.height;
            int width = Mathf.RoundToInt(height * aspect);
            Screen.SetResolution(width, height, true);
        }
    }
}