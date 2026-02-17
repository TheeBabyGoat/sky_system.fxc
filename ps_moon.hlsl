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

SamplerState moonSampler_s : register(s7);
Texture2D<float4> moonSampler : register(t7);


// 3Dmigoto declarations
#define cmp -
Texture1D<float4> IniParams : register(t120);
Texture2D<float4> StereoParams : register(t125);


void main( 
  float4 v0 : SV_Position0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = float2(-0.5,-0.5) + v1.xy;
  r0.xy = r0.xy + r0.xy;
  r0.x = dot(r0.xy, r0.xy);
  r0.x = 1 + -r0.x;
  r0.y = sqrt(r0.x);
  r0.xz = v1.xy * float2(2,2) + float2(-1,-1);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(lunarCycle.xyz, lunarCycle.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = lunarCycle.xyz * r0.www;
  r0.x = dot(r0.xyz, r1.xyz);
  r0.x = max(0, r0.x);
  r1.xyzw = moonSampler.Sample(moonSampler_s, v1.xy).xyzw;
  r0.yzw = moonColor.xyz * r1.xyz;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = moonIntensity * r0.xyz;
  r0.xyz = r0.xyz * r1.www;
  r0.xyz = v2.www * r0.xyz;
  o0.xyz = globalScalars3.zzz * r0.xyz;
  o0.w = 1;
  return;
}