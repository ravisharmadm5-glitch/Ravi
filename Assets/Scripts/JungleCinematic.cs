using UnityEngine;
[RequireComponent(typeof(Camera))]
public class JungleCinematic:MonoBehaviour {
 Material mat;
 void OnRenderImage(RenderTexture src,RenderTexture dst){
 if(!mat){var shader=Resources.Load<Shader>("JungleCinematic");if(!shader||!shader.isSupported){Graphics.Blit(src,dst);return;}mat=new Material(shader);}
 var a=RenderTexture.GetTemporary(Mathf.Max(1,src.width/2),Mathf.Max(1,src.height/2),0,RenderTextureFormat.DefaultHDR);
 var b=RenderTexture.GetTemporary(a.width,a.height,0,RenderTextureFormat.DefaultHDR);
 Graphics.Blit(src,a,mat,0);
 for(int i=0;i<3;i++){mat.SetVector("_Direction",new Vector4(1+i,0,0,0));Graphics.Blit(a,b,mat,1);mat.SetVector("_Direction",new Vector4(0,1+i,0,0));Graphics.Blit(b,a,mat,1);}
 mat.SetTexture("_Bloom",a);Graphics.Blit(src,dst,mat,2);RenderTexture.ReleaseTemporary(a);RenderTexture.ReleaseTemporary(b);
 }
 void OnDestroy(){if(mat)Destroy(mat);}
}