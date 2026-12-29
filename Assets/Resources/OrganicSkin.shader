Shader "Jungle/OrganicSkin" {
 Properties {_Color("Color",Color)=(1,1,1,1) _MainTex("Albedo",2D)="white"{} _NormalTex("Normal",2D)="bump"{} _RoughTex("Roughness",2D)="white"{} _Frog("Frog",Float)=0 _Snake("Snake",Float)=0}
 SubShader {Tags {"RenderType"="Opaque"}
 CGPROGRAM
 #pragma surface surf Standard fullforwardshadows addshadow vertex:vert
 #pragma target 3.0
 sampler2D _MainTex,_NormalTex,_RoughTex;fixed4 _Color;float _Frog,_Snake;
 struct Input {float2 uv_MainTex;float3 localPos;};
 void vert(inout appdata_full v,out Input o){UNITY_INITIALIZE_OUTPUT(Input,o);o.localPos=v.vertex.xyz;}
 void surf(Input i,inout SurfaceOutputStandard o){float2 uv=lerp(i.localPos.xz*4,i.uv_MainTex*float2(4,12),_Snake);float mask=saturate(_Frog+_Snake);float3 c=_Color.rgb*lerp(1,tex2D(_MainTex,uv).r,mask);float belly=smoothstep(.05,.26,-i.localPos.z)*(1-smoothstep(.28,.55,i.localPos.y));c=lerp(c,float3(.83,.72,.43),belly*_Frog*.85);float row=floor(i.uv_MainTex.y*110);float2 cell=frac(float2(i.uv_MainTex.x*16+fmod(row,2)*.5,i.uv_MainTex.y*110))-.5;c*=1-_Snake*smoothstep(.34,.49,abs(cell.x)+abs(cell.y)*.55)*.24;o.Albedo=c;o.Smoothness=lerp(.75,1-tex2D(_RoughTex,uv).r,mask);o.Metallic=0;o.Occlusion=.9;o.Alpha=1;}
 ENDCG
 } Fallback "Diffuse"
}