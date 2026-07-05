#if UNITY_EDITOR
using System.IO;
using UnityEditor;
using UnityEditor.Callbacks;
using UnityEditor.iOS.Xcode;
using UnityEngine;

public class iOSPostProcessBuild
{
    [PostProcessBuild]
    public static void OnPostProcessBuild(BuildTarget target, string pathToBuiltProject)
    {
        if (target != BuildTarget.iOS)
            return;

        ModifyInfoPlist(pathToBuiltProject);
    }

    private static void ModifyInfoPlist(string pathToBuiltProject)
    {
        string plistPath = Path.Combine(pathToBuiltProject, "Info.plist");

        PlistDocument plist = new PlistDocument();
        plist.ReadFromFile(plistPath);

        PlistElementDict root = plist.root;

        root.SetBoolean("UISupportsTrueScreenSizeOnMac", true);

        // root.SetBoolean("UILaunchToFullScreenByDefaultOnMac", true);

        plist.WriteToFile(plistPath);
    }
}
#endif