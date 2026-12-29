using UnityEditor;
using UnityEditor.Build;
using UnityEditor.SceneManagement;
using UnityEngine;
public static class CloudSceneSetup {
 public static void Prepare(){
 FreeArtImport.Prepare();
 const string path="Assets/JungleScene.unity";
 var scene=EditorSceneManager.NewScene(NewSceneSetup.EmptyScene,NewSceneMode.Single);
 new GameObject("Jungle Game").AddComponent<JungleGame>();
 EditorSceneManager.SaveScene(scene,path);
 EditorBuildSettings.scenes=new[]{new EditorBuildSettingsScene(path,true)};
 PlayerSettings.productName="Jungle Frogs 3D";
 PlayerSettings.SetApplicationIdentifier(NamedBuildTarget.Android,"com.junglefrogstudio.junglefrogs3d");
 PlayerSettings.defaultInterfaceOrientation=UIOrientation.LandscapeLeft;
 PlayerSettings.Android.targetArchitectures=AndroidArchitecture.ARM64;
 PlayerSettings.SetScriptingBackend(NamedBuildTarget.Android,ScriptingImplementation.IL2CPP);
 EditorUserBuildSettings.buildAppBundle=false;
 AssetDatabase.SaveAssets();
 }
}