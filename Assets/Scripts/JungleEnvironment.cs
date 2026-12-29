using UnityEngine;
using System.Collections.Generic;
public static class JungleEnvironment {
 static Dictionary<string,Material> materials=new Dictionary<string,Material>();
 public static Material Surface(string kind,Color tint){
 string key=kind+tint.ToString();if(materials.ContainsKey(key))return materials[key];
 var m=new Material(Resources.Load<Shader>("JunglePBR"));m.color=tint;
 const int n=256;var albedo=new Texture2D(n,n,TextureFormat.RGBA32,true);var normal=new Texture2D(n,n,TextureFormat.RGBA32,true,true);var rough=new Texture2D(n,n,TextureFormat.RGBA32,true,true);
 var h=new float[n,n];var a=new Color[n*n];var b=new Color[n*n];var c=new Color[n*n];
 for(int y=0;y<n;y++)for(int x=0;x<n;x++){float u=x/(float)n,v=y/(float)n;float noise=Mathf.PerlinNoise(u*12,v*12),fine=Mathf.PerlinNoise(u*70,v*70);float pattern=noise*.65f+fine*.35f;
 if(kind=="wood")pattern=.5f+.3f*Mathf.Sin(u*95+noise*5)+fine*.15f;
 if(kind=="leaf")pattern=.5f+.25f*Mathf.Sin(v*85+Mathf.Abs(u-.5f)*30)+noise*.2f;
 if(kind=="skin")pattern=.55f+.25f*Mathf.Sin(u*100)*Mathf.Sin(v*100)+noise*.15f;
 if(kind=="water")pattern=.5f+.2f*Mathf.Sin(u*35+v*28+noise*4);
 h[x,y]=pattern;float shade=.65f+pattern*.55f;a[y*n+x]=new Color(shade,shade,shade,1);float r=kind=="water"?.15f:kind=="skin"?.42f:kind=="leaf"?.58f:.8f;c[y*n+x]=new Color(Mathf.Clamp01(r+(pattern-.5f)*.18f),0,0,1);}
 for(int y=0;y<n;y++)for(int x=0;x<n;x++){float dx=h[(x+1)%n,y]-h[(x+n-1)%n,y],dy=h[x,(y+1)%n]-h[x,(y+n-1)%n];Vector3 q=new Vector3(-dx*2,-dy*2,1).normalized;b[y*n+x]=new Color(q.x*.5f+.5f,q.y*.5f+.5f,q.z*.5f+.5f,1);}
 albedo.SetPixels(a);normal.SetPixels(b);rough.SetPixels(c);albedo.Apply(true,true);normal.Apply(true,true);rough.Apply(true,true);m.SetTexture("_MainTex",albedo);m.SetTexture("_NormalTex",normal);m.SetTexture("_RoughTex",rough);if(kind=="water")m.SetFloat("_Water",1);materials[key]=m;return m;
 }
 static void MeshPart(string name,Vector3 p,Mesh mesh,Material m){var g=new GameObject(name);g.transform.position=p;g.AddComponent<MeshFilter>().sharedMesh=mesh;g.AddComponent<MeshRenderer>().sharedMaterial=m;}
 static Mesh Branch(Vector3[] path,float radius,int sides){var v=new List<Vector3>();var uv=new List<Vector2>();var t=new List<int>();for(int i=0;i<path.Length;i++){Vector3 d=(path[Mathf.Min(i+1,path.Length-1)]-path[Mathf.Max(0,i-1)]).normalized;Vector3 r=Vector3.Cross(d,Vector3.forward).normalized;if(r.sqrMagnitude<.1f)r=Vector3.right;Vector3 q=Vector3.Cross(d,r);float w=radius*Mathf.Lerp(1,.16f,i/(float)(path.Length-1));for(int j=0;j<=sides;j++){float a=j*6.283185f/sides;v.Add(path[i]+(r*Mathf.Cos(a)+q*Mathf.Sin(a))*w);uv.Add(new Vector2(j/(float)sides,i*.45f));if(i>0&&j<sides){int k=i*(sides+1)+j;t.AddRange(new[]{k-sides-1,k-sides,k,k-sides,k+1,k});}}}var m=new Mesh();m.SetVertices(v);m.SetUVs(0,uv);m.SetTriangles(t,0);m.RecalculateNormals();return m;}
 static Mesh Crown(int seed,float length){var v=new List<Vector3>();var uv=new List<Vector2>();var t=new List<int>();var rng=new System.Random(seed);for(int f=0;f<9;f++){float angle=f*6.283185f/9+(float)rng.NextDouble()*.3f;Vector3 d=new Vector3(Mathf.Cos(angle),0,Mathf.Sin(angle)),s=Vector3.Cross(Vector3.up,d);for(int k=0;k<12;k++){float u=.1f+k*.075f;Vector3 p=d*u*length+Vector3.up*(Mathf.Sin(u*3.1f)*.65f-u*u*.8f);for(int side=-1;side<=1;side+=2){Vector3 tip=p+s*side*length*.25f*Mathf.Sin(u*3.14f)+d*.28f;int a=v.Count;v.Add(p-d*.055f);v.Add((p+tip)*.5f+Vector3.up*.08f);v.Add(p+d*.055f);v.Add(tip);uv.Add(new Vector2(0,0));uv.Add(new Vector2(.5f,.5f));uv.Add(new Vector2(1,0));uv.Add(new Vector2(.5f,1));t.AddRange(new[]{a,a+1,a+2,a+1,a+3,a+2,a+2,a+1,a,a+2,a+3,a+1});}}}var m=new Mesh();m.SetVertices(v);m.SetUVs(0,uv);m.SetTriangles(t,0);m.RecalculateNormals();return m;}
 public static void Populate(){var wood=Surface("wood",new Color(.38f,.23f,.12f));var leaf=Surface("leaf",new Color(.18f,.53f,.22f));var rng=new System.Random(73);for(int i=0;i<32;i++){float a=i*6.283185f/32,r=9+(float)rng.NextDouble()*6;Vector3 p=new Vector3(Mathf.Cos(a)*r,-.4f,Mathf.Sin(a)*r);float h=2.5f+(float)rng.NextDouble()*2;var path=new Vector3[9];for(int k=0;k<9;k++){float u=k/8f;path[k]=new Vector3(Mathf.Sin(u*1.7f)*.6f,u*h,Mathf.Sin(u*2)*.25f);}MeshPart("Curved tropical trunk",p,Branch(path,.23f,10),wood);MeshPart("Palm leaflets",p+path[8],Crown(i,1.8f),leaf);if(i%2==0)MeshPart("Understory fern",p*.86f,Crown(i+100,.9f),leaf);}}
}
