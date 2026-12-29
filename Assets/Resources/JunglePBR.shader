Shader "Jungle/PBR" {
 Properties { _Color("Tint",Color)=(1,1,1,1) _MainTex("Albedo",2D)="white"{} _NormalTex("Normal",2D)="bump"{} _RoughTex("Roughness",2D)="white"{} _Water("Water",Float)=0 }
 SubShader { Tags {"RenderType"="Opaque"} Cull Off
 CGPROGRAM
 #pragma surface surf Standard fullforwardshadows addshadow
 #pragma target 3.0
 sampler2D _MainTex,_NormalTex,_RoughTex; fixed4 _Color; float _Water;
 struct Input {float2 uv_MainTex;};
 void surf(Input i,inout SurfaceOutputStandard o){float2 uv=i.uv_MainTex*3+_Water*_Time.y*float2(.03,.02);o.Albedo=tex2D(_MainTex,uv).rgb*_Color.rgb;float3 n=tex2D(_NormalTex,uv).xyz*2-1;o.Normal=normalize(float3(n.xy*.45,max(.2,n.z)));o.Smoothness=1-tex2D(_RoughTex,uv).r;o.Metallic=0;o.Occlusion=.85;o.Alpha=1;}
 ENDCG
 } Fallback "Diffuse"
}