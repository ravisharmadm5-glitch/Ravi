Shader "Hidden/JungleCinematic" {
 Properties {_MainTex("Source",2D)="white"{} _Bloom("Bloom",2D)="black"{}}
 SubShader {Cull Off ZWrite Off ZTest Always
 CGINCLUDE
 #include "UnityCG.cginc"
 sampler2D _MainTex,_Bloom;float4 _MainTex_TexelSize,_Direction;
 float4 extract(v2f_img i):SV_Target {float3 c=tex2D(_MainTex,i.uv).rgb;return float4(c*max(0,1-.85/max(.001,max(c.r,max(c.g,c.b)))),1);}
 float4 blur(v2f_img i):SV_Target {float2 d=_MainTex_TexelSize.xy*_Direction.xy;return tex2D(_MainTex,i.uv)*.4+(tex2D(_MainTex,i.uv+d)+tex2D(_MainTex,i.uv-d))*.24+(tex2D(_MainTex,i.uv+d*2)+tex2D(_MainTex,i.uv-d*2))*.06;}
 float4 grade(v2f_img i):SV_Target {float3 c=tex2D(_MainTex,i.uv).rgb+tex2D(_Bloom,i.uv).rgb*.22;c=max(0,c*1.15);c=saturate((c*(2.51*c+.03))/(c*(2.43*c+.59)+.14));float lum=dot(c,float3(.2126,.7152,.0722));c=lerp(lum.xxx,c,1.08);c*=1-.13*dot(i.uv-.5,i.uv-.5)*2;return float4(c,1);}
 ENDCG
 Pass {CGPROGRAM
 #pragma vertex vert_img
 #pragma fragment extract
 ENDCG}
 Pass {CGPROGRAM
 #pragma vertex vert_img
 #pragma fragment blur
 ENDCG}
 Pass {CGPROGRAM
 #pragma vertex vert_img
 #pragma fragment grade
 ENDCG}
 } Fallback Off
}