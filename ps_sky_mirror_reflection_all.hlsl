// ---- Created with 3Dmigoto v1.2.45 on Tue Feb 17 12:03:10 2026

cbuffer misc_globals : register(b2)
{
  float4 globalFade : packoffset(c0);
  float globalHeightScale : packoffset(c1);
  float4 g_Rage_Tessellation_CameraPosition : packoffset(c2);
  float4 g_Rage_Tessellation_CameraZAxis : packoffset(c3);
  float4 g_Rage_Tessellation_ScreenSpaceErrorParams : packoffset(c4);
  float4 g_Rage_Tessellation_LinearScale : packoffset(c5);
  float4 g_Rage_Tessellation_Frustum[4] : packoffset(c6);
  float4 g_Rage_Tessellation_Epsilons : packoffset(c10);
  float4 globalScalars : packoffset(c11);
  float4 globalScalars2 : packoffset(c12);
  float4 globalScalars3 : packoffset(c13);
  float4 globalScreenSize : packoffset(c14);
  uint4 gTargetAAParams : packoffset(c15);
  float4 colorize : packoffset(c16);
  float4 gGlobalParticleShadowBias : packoffset(c17);
  float gGlobalParticleDofAlphaScale : packoffset(c18);
  float gGlobalFogIntensity : packoffset(c18.y);
  float4 gPlayerLFootPos : packoffset(c19);
  float4 gPlayerRFootPos : packoffset(c20);
}

cbuffer sky_system_locals : register(b12)
{
  float3 azimuthEastColor : packoffset(c0);
  float3 azimuthWestColor : packoffset(c1);
  float3 azimuthTransitionColor : packoffset(c2);
  float azimuthTransitionPosition : packoffset(c2.w);
  float3 zenithColor : packoffset(c3);
  float3 zenithTransitionColor : packoffset(c4);
  float4 zenithConstants : packoffset(c5);
  float4 skyPlaneColor : packoffset(c6);
  float4 skyPlaneParams : packoffset(c7);
  float hdrIntensity : packoffset(c8);
  float3 sunColor : packoffset(c8.y);
  float3 sunColorHdr : packoffset(c9);
  float3 sunDiscColorHdr : packoffset(c10);
  float4 sunConstants : packoffset(c11);
  float3 sunDirection : packoffset(c12);
  float3 sunPosition : packoffset(c13);
  float3 cloudBaseMinusMidColour : packoffset(c14);
  float3 cloudMidColour : packoffset(c15);
  float3 cloudShadowMinusBaseColourTimesShadowStrength : packoffset(c16);
  float4 cloudDetailConstants : packoffset(c17);
  float4 cloudConstants1 : packoffset(c18);
  float4 cloudConstants2 : packoffset(c19);
  float4 smallCloudConstants : packoffset(c20);
  float3 smallCloudColorHdr : packoffset(c21);
  float4 effectsConstants : packoffset(c22);
  float horizonLevel : packoffset(c23);
  float3 speedConstants : packoffset(c23.y);
  float starfieldIntensity : packoffset(c24);
  float3 moonDirection : packoffset(c24.y);
  float3 moonPosition : packoffset(c25);
  float moonIntensity : packoffset(c25.w);
  float3 lunarCycle : packoffset(c26);
  float3 moonColor : packoffset(c27);
  float noiseFrequency : packoffset(c27.w);
  float noiseScale : packoffset(c28);
  float noiseThreshold : packoffset(c28.y);
  float noiseSoftness : packoffset(c28.z);
  float noiseDensityOffset : packoffset(c28.w);
  float2 noisePhase : packoffset(c29);
}

SamplerState perlinSampler_s : register(s3);
SamplerState highDetailSampler_s : register(s4);
SamplerState starFieldSampler_s : register(s5);
SamplerState ditherSampler_s : register(s6);
Texture2D<float4> perlinSampler : register(t3);
Texture2D<float4> highDetailSampler : register(t4);
Texture2D<float4> starFieldSampler : register(t5);
Texture2D<float4> ditherSampler : register(t6);


// 3Dmigoto declarations
#define cmp -
Texture1D<float4> IniParams : register(t120);
Texture2D<float4> StereoParams : register(t125);


void main( 
  float4 v0 : SV_Position0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  float4 v6 : TEXCOORD5,
  float4 v7 : TEXCOORD6,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = highDetailSampler.Sample(highDetailSampler_s, v4.xy).xyzw;
  r0.x = -0.5 + r0.x;
  r0.x = cloudDetailConstants.x * r0.x;
  r1.xyzw = highDetailSampler.Sample(highDetailSampler_s, v5.zw).xyzw;
  r0.z = -0.5 + r1.x;
  r0.y = smallCloudConstants.y * r0.z;
  r1.xyzw = highDetailSampler.Sample(highDetailSampler_s, v4.zw).xyzw;
  r1.x = -0.5 + r1.x;
  r0.z = cloudConstants2.z * r1.x;
  r2.xyzw = perlinSampler.Sample(perlinSampler_s, v1.zw).xyzw;
  r0.z = r0.z * cloudDetailConstants.z + r2.x;
  r0.z = cloudConstants1.x * r0.z;
  r3.xyzw = perlinSampler.Sample(perlinSampler_s, v1.xy).xyzw;
  r0.z = r3.x * r0.z;
  r0.w = saturate(-r0.z * 2 + 1);
  r0.xy = r0.xy * r0.ww;
  r0.xy = r0.xy * r3.zz;
  r4.x = cloudDetailConstants.z;
  r4.y = smallCloudConstants.y;
  r1.y = 1 + -r3.z;
  r0.xy = r1.xy * r4.xy + r0.xy;
  r0.w = r2.y + r0.x;
  r1.xyz = r0.www * cloudShadowMinusBaseColourTimesShadowStrength.xyz + cloudBaseMinusMidColour.xyz;
  r1.xyz = r0.zzz * r1.xyz + cloudMidColour.xyz;
  r3.y = 0;
  r0.xy = r3.xy + r0.xy;
  r2.x = cloudConstants1.y * r0.x;
  r2.y = smallCloudConstants.z * r0.y;
  r0.x = saturate(1 + -r0.x);
  r3.y = -smallCloudConstants.w;
  r3.xz = -cloudConstants1.zw;
  r0.yz = saturate(r3.xy + r2.xy);
  r0.yz = r0.yz * r0.yz;
  r0.w = dot(v2.xyzw, v2.xyzw);
  r0.w = rsqrt(r0.w);
  r2.xyz = v2.xyz * r0.www;
  r0.w = saturate(r2.z * 5 + r3.z);
  r3.xy = r0.yz * r0.ww;
  r0.y = -r0.y * r0.w + 1;
  r0.y = r3.y * r0.y;
  r0.y = r0.y * 0.300000012 + r3.x;
  r4.x = dot(r2.xyz, -sunDirection.xyz);
  r4.y = dot(r2.xyz, moonDirection.xyz);
  r0.z = -sunConstants.x * r4.x + sunConstants.y;
  r0.z = log2(abs(r0.z));
  r0.z = 1.5 * r0.z;
  r0.z = exp2(r0.z);
  r0.w = r4.x * r4.x + 1;
  r4.x = saturate(-r4.x);
  r2.xy = float2(1,1) + -r4.xy;
  r0.z = r0.w / r0.z;
  r0.w = sunConstants.z * r0.z;
  r0.z = saturate(-r0.z * sunConstants.z + 1);
  r0.w = saturate(r0.w);
  r4.xyz = sunColorHdr.xyz * r0.www;
  r4.xyz = sunConstants.www * r4.xyz;
  r4.xyz = v3.xyz * r0.zzz + r4.xyz;
  r5.xyz = smallCloudColorHdr.xyz + -r4.xyz;
  r4.xyz = r3.yyy * r5.xyz + r4.xyz;
  r1.xyz = r1.xyz * cloudConstants2.www + -r4.xyz;
  r1.xyz = r3.xxx * r1.xyz + r4.xyz;
  r0.z = r3.x + r3.y;
  o0.w = saturate(v2.w + -r0.z);
  r0.zw = r2.xy / effectsConstants.xz;
  r1.w = cmp(r2.y >= 0.000544750015);
  r1.w = r1.w ? 1.000000 : 0;
  r0.zw = saturate(float2(100,100) * r0.zw);
  r0.zw = float2(1,1) + -r0.zw;
  r0.zw = r0.zw * r0.yy;
  r0.y = 1 + -r0.y;
  r0.xz = r0.zw * r0.xx;
  r0.xz = r0.xz * r0.xz;
  r0.xz = r0.xz * r0.xz;
  r0.w = lunarCycle.y * 0.5 + 0.5;
  r0.w = effectsConstants.w * r0.w;
  r0.z = r0.z * r0.w;
  r0.x = effectsConstants.y * r0.x;
  r2.xyz = moonColor.xyz * r0.zzz;
  r0.xzw = sunColor.xyz * r0.xxx + r2.xyz;
  r0.xzw = r1.xyz + r0.xzw;
  r2.xyzw = starFieldSampler.Sample(starFieldSampler_s, v6.xy).xyzw;
  r1.xyz = saturate(r2.xyz * float3(2,2,2) + float3(-0.100000001,-0.100000001,-0.100000001));
  r1.xyz = starfieldIntensity * r1.xyz;
  r1.xyz = r1.xyz * r1.www;
  r0.xyz = r1.xyz * r0.yyy + r0.xzw;
  r1.xyz = v7.xyz + -r0.xyz;
  r0.xyz = v7.www * r1.xyz + r0.xyz;
  r1.xyzw = ditherSampler.Sample(ditherSampler_s, v5.xy).xyzw;
  r0.w = -0.5 + r1.x;
  r0.xyz = r0.www * float3(9.99999975e-05,9.99999975e-05,9.99999975e-05) + r0.xyz;
  o0.xyz = globalScalars3.zzz * r0.xyz;
  return;
}