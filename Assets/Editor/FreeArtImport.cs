using UnityEngine;
using UnityEditor;
using System;
using System.IO;
using System.IO.Compression;
using System.Net.Http;
public static class FreeArtImport {
 public static void Prepare(){
 string[,] sets={{"wood","Bark016"},{"stone","Rock064"},{"leaf","Moss002"}};
 using(var client=new HttpClient()){client.Timeout=TimeSpan.FromSeconds(90);client.DefaultRequestHeaders.UserAgent.ParseAdd("JungleFrogs3D/1.0");
 for(int i=0;i<sets.GetLength(0);i++){string kind=sets[i,0],id=sets[i,1];string dir="Assets/Resources/FreeArt/"+kind;Directory.CreateDirectory(dir);try{
 if(!File.Exists(dir+"/Color.jpg")||!File.Exists(dir+"/Normal.jpg")||!File.Exists(dir+"/Roughness.jpg")){
 var bytes=client.GetByteArrayAsync("https://ambientcg.com/get?file="+id+"_2K-JPG.zip").GetAwaiter().GetResult();
 using(var zip=new ZipArchive(new MemoryStream(bytes),ZipArchiveMode.Read)){foreach(var e in zip.Entries){string name=e.Name;string map=name.EndsWith("_Color.jpg",StringComparison.OrdinalIgnoreCase)?"Color":name.EndsWith("_NormalGL.jpg",StringComparison.OrdinalIgnoreCase)?"Normal":name.EndsWith("_Roughness.jpg",StringComparison.OrdinalIgnoreCase)?"Roughness":null;if(map==null)continue;using(var input=e.Open())using(var output=File.Create(dir+"/"+map+".jpg"))input.CopyTo(output);}}}
 AssetDatabase.Refresh();foreach(string map in new[]{"Color","Normal","Roughness"}){var importer=AssetImporter.GetAtPath(dir+"/"+map+".jpg") as TextureImporter;if(importer==null)continue;importer.sRGBTexture=map=="Color";importer.maxTextureSize=2048;importer.mipmapEnabled=true;importer.textureCompression=TextureImporterCompression.CompressedHQ;importer.SaveAndReimport();}
 Debug.Log("FreeArt imported "+id);
 }catch(Exception ex){Debug.LogWarning("FreeArt fallback for "+id+": "+ex.Message);}}}
 }
}