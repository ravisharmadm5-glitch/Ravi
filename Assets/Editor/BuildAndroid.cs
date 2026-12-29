using UnityEditor;
using UnityEditor.Build;
using UnityEditor.Build.Reporting;
using UnityEngine;
using System.IO;
public static class BuildAndroid {
 public static void Build(){
 Directory.CreateDirectory("Builds/Android");
 PlayerSettings.productName="Jungle Frogs 3D";
 PlayerSettings.SetApplicationIdentifier(NamedBuildTarget.Android,"com.junglefrogstudio.junglefrogs3d");
 PlayerSettings.defaultInterfaceOrientation=UIOrientation.LandscapeLeft;
 PlayerSettings.Android.targetArchitectures=AndroidArchitecture.ARM64;
 PlayerSettings.SetScriptingBackend(NamedBuildTarget.Android,ScriptingImplementation.IL2CPP);
 EditorUserBuildSettings.buildAppBundle=false;
 var scene=UnityEditor.SceneManagement.EditorSceneManager.NewScene(UnityEditor.SceneManagement.NewSceneSetup.EmptyScene);
 new GameObject("Jungle Game").AddComponent<JungleGame>();
 const string path="Assets/JungleScene.unity";
 UnityEditor.SceneManagement.EditorSceneManager.SaveScene(scene,path);
 var report=BuildPipeline.BuildPlayer(new BuildPlayerOptions{scenes=new[]{path},locationPathName="Builds/Android/JungleFrogs3D.apk",target=BuildTarget.Android,options=BuildOptions.None});
 if(report.summary.result!=BuildResult.Succeeded)throw new System.Exception("Android build failed");
 }
}