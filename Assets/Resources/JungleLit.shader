Shader "Jungle/MobileLit" { Properties {_Color("Color",Color)=(1,1,1,1)} SubShader {Tags {"RenderType"="Opaque"} CGPROGRAM
 #pragma surface surf Standard fullforwardshadows addshadow
 #pragma target 3.0
 fixed4 _Color;struct Input {float3 worldPos;};void surf(Input i,inout SurfaceOutputStandard o){o.Albedo=_Color.rgb;o.Smoothness=.35;o.Metallic=.05;o.Alpha=1;}
 ENDCG
 } Fallback "Diffuse" }