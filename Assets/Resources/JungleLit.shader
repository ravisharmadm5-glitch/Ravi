Shader "Jungle/MobileLit" {
 Properties { _Color ("Color", Color) = (1,1,1,1) }
 SubShader { Tags { "RenderType"="Opaque" } Pass {
 CGPROGRAM
 #pragma vertex vert
 #pragma fragment frag
 #include "UnityCG.cginc"
 fixed4 _Color;
 struct v2f { float4 pos:SV_POSITION; float3 normal:TEXCOORD0; float3 world:TEXCOORD1; };
 v2f vert(appdata_base v){v2f o;o.pos=UnityObjectToClipPos(v.vertex);o.normal=UnityObjectToWorldNormal(v.normal);o.world=mul(unity_ObjectToWorld,v.vertex).xyz;return o;}
 fixed4 frag(v2f i):SV_Target {
 float3 n=normalize(i.normal), l=normalize(float3(-.4,.8,-.5)), v=normalize(_WorldSpaceCameraPos-i.world);
 float diffuse=saturate(dot(n,l));float rim=pow(1-saturate(dot(n,v)),3);
 float spec=pow(saturate(dot(n,normalize(l+v))),28)*.22;
 float grain=sin(i.world.x*91+sin(i.world.z*43))*sin(i.world.y*73+i.world.z*61);
 float3 baseColor=_Color.rgb*(1+grain*.035);
 float3 c=baseColor*(float3(.38,.48,.53)+diffuse*float3(.83,.72,.51))+spec*float3(1,.85,.58)+rim*.08*float3(.4,.8,.7);
 float fog=saturate((distance(_WorldSpaceCameraPos,i.world)-24)/38)*.55;
 return fixed4(lerp(c,float3(.12,.29,.31),fog),1);}
 ENDCG
 } } Fallback Off
}