Shader "Jungle/PBR" {
 Properties { _Color("Tint",Color)=(1,1,1,1) _MainTex("Albedo",2D)="white"{} _NormalTex("Normal",2D)="bump"{} _RoughTex("Roughness",2D)="white"{} _Water("Water",Float)=0 }
 SubShader { Tags {"RenderType"="Opaque"} Cull Off Pass {
 CGPROGRAM
 #pragma vertex vert
 #pragma fragment frag
 #pragma target 3.0
 #include "UnityCG.cginc"
 sampler2D _MainTex,_NormalTex,_RoughTex;float4 _Color;float _Water;
 struct app {float4 vertex:POSITION;float3 normal:NORMAL;float2 uv:TEXCOORD0;};
 struct vary {float4 pos:SV_POSITION;float3 n:TEXCOORD0;float3 w:TEXCOORD1;float2 uv:TEXCOORD2;};
 vary vert(app a){vary o;o.pos=UnityObjectToClipPos(a.vertex);o.n=UnityObjectToWorldNormal(a.normal);o.w=mul(unity_ObjectToWorld,a.vertex).xyz;o.uv=a.uv;return o;}
 float4 frag(vary i):SV_Target {
 float2 uv=i.uv*3+_Water*_Time.y*float2(.03,.02);
 float3 n=normalize(i.n),dp1=ddx(i.w),dp2=ddy(i.w);float2 du1=ddx(uv),du2=ddy(uv);
 float3 t=dp1*du2.y-dp2*du1.y,b=dp2*du1.x-dp1*du2.x;
 t=normalize(t+float3(.00001,0,0));b=normalize(b+float3(0,.00001,0));
 float3 nm=tex2D(_NormalTex,uv).xyz*2-1;n=normalize(n*max(.3,nm.z)+.35*(t*nm.x+b*nm.y));
 float3 base=tex2D(_MainTex,uv).rgb*_Color.rgb;float rough=max(.15,tex2D(_RoughTex,uv).r);
 float3 l=normalize(float3(-.4,.8,-.5)),v=normalize(_WorldSpaceCameraPos-i.w),h=normalize(l+v);
 float nl=saturate(dot(n,l)),nv=max(.001,saturate(dot(n,v))),nh=saturate(dot(n,h)),vh=saturate(dot(v,h));
 float a=rough*rough,a2=a*a,d=a2/(3.14159*pow(max(.001,nh*nh*(a2-1)+1),2));
 float k=(rough+1)*(rough+1)/8,g=nl/(nl*(1-k)+k)*nv/(nv*(1-k)+k);
 float f=.04+.96*pow(1-vh,5);float spec=min(2,d*g*f/max(.001,4*nl*nv));
 float3 col=base*(.42+nl*.8)+spec*nl;col=lerp(col,float3(.12,.29,.31),saturate((distance(_WorldSpaceCameraPos,i.w)-24)/38)*.5);return float4(col,1);
 }
 ENDCG
 } } Fallback Off
}