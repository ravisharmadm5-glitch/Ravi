Shader "Jungle/OrganicSkin" {
 Properties { _Color ("Color", Color) = (1,1,1,1) _Frog ("Frog", Float)=0 _Snake ("Snake", Float)=0 }
 SubShader { Tags {"RenderType"="Opaque"} Pass {
 CGPROGRAM
 #pragma vertex vert
 #pragma fragment frag
 #include "UnityCG.cginc"
 fixed4 _Color; float _Frog,_Snake;
 struct app {float4 vertex:POSITION;float3 normal:NORMAL;float2 uv:TEXCOORD0;};
 struct vary {float4 pos:SV_POSITION;float3 n:TEXCOORD0;float3 w:TEXCOORD1;float3 p:TEXCOORD2;float2 uv:TEXCOORD3;};
 vary vert(app a){vary o;o.pos=UnityObjectToClipPos(a.vertex);o.n=UnityObjectToWorldNormal(a.normal);o.w=mul(unity_ObjectToWorld,a.vertex).xyz;o.p=a.vertex.xyz;o.uv=a.uv;return o;}
 fixed4 frag(vary i):SV_Target {
 float3 n=normalize(i.n),v=normalize(_WorldSpaceCameraPos-i.w),l=normalize(float3(-.4,.8,-.5));
 float3 c=_Color.rgb;
 float belly=smoothstep(.05,.26,-i.p.z)*smoothstep(.55,.28,i.p.y);
 float mottling=sin(i.p.x*39+sin(i.p.z*27))*sin(i.p.z*43+i.p.y*23);
 c=lerp(c,c*(.72+.28*smoothstep(-.5,.6,mottling)),_Frog);
 c=lerp(c,float3(.92,.83,.48),belly*_Frog*.85);
 float row=floor(i.uv.y*110);float2 cell=frac(float2(i.uv.x*16+fmod(row,2)*.5,i.uv.y*110))-.5;
 float scale=smoothstep(.34,.49,abs(cell.x)+abs(cell.y)*.55);
 c*=1-_Snake*scale*.24;
 float band=.8+.2*sin(i.uv.y*75+sin(i.uv.x*6.283)*2);
 c*=lerp(1,band,_Snake);
 float diffuse=saturate(dot(n,l));float spec=pow(saturate(dot(n,normalize(l+v))),38);
 return fixed4(c*(.42+diffuse*.85)+spec*.32+pow(1-saturate(dot(n,v)),4)*.07,1);
 }
 ENDCG
 } } Fallback Off
}