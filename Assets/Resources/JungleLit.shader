Shader "Jungle/MobileLit" {
 Properties { _Color ("Color", Color) = (1,1,1,1) }
 SubShader { Tags { "RenderType"="Opaque" } Pass {
 CGPROGRAM
 #pragma vertex vert
 #pragma fragment frag
 #include "UnityCG.cginc"
 fixed4 _Color;
 struct v2f { float4 pos:SV_POSITION; float3 normal:TEXCOORD0; };
 v2f vert(appdata_base v){v2f o;o.pos=UnityObjectToClipPos(v.vertex);o.normal=UnityObjectToWorldNormal(v.normal);return o;}
 fixed4 frag(v2f i):SV_Target {float l=.45+.55*saturate(dot(normalize(i.normal),normalize(float3(-.4,.8,-.5))));return fixed4(_Color.rgb*l,1);}
 ENDCG
 } } Fallback Off
}