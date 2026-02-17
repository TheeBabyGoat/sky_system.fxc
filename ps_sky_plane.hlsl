// ---- Created with 3Dmigoto v1.2.45 on Tue Feb 17 12:03:12 2026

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

cbuffer lighting_globals : register(b3)
{
  float4 gDirectionalLight : packoffset(c0);
  float4 gDirectionalColour : packoffset(c1);
  int gNumForwardLights : packoffset(c2);
  float4 gLightPositionAndInvDistSqr[8] : packoffset(c3);
  float4 gLightDirectionAndFalloffExponent[8] : packoffset(c11);
  float4 gLightColourAndCapsuleExtent[8] : packoffset(c19);
  float gLightConeScale[8] : packoffset(c27);
  float gLightConeOffset[8] : packoffset(c35);
  float4 gLightNaturalAmbient0 : packoffset(c43);
  float4 gLightNaturalAmbient1 : packoffset(c44);
  float4 gLightArtificialIntAmbient0 : packoffset(c45);
  float4 gLightArtificialIntAmbient1 : packoffset(c46);
  float4 gLightArtificialExtAmbient0 : packoffset(c47);
  float4 gLightArtificialExtAmbient1 : packoffset(c48);
  float4 gDirectionalAmbientColour : packoffset(c49);
  float4 globalFogParams[5] : packoffset(c50);
  float4 globalFogColor : packoffset(c55);
  float4 globalFogColorE : packoffset(c56);
  float4 globalFogColorN : packoffset(c57);
  float4 globalFogColorMoon : packoffset(c58);
  float4 gReflectionTweaks : packoffset(c59);
}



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
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = dot(v2.xyz, v2.xyz);
  r0.y = sqrt(r0.x);
  r0.x = rsqrt(r0.x);
  r1.x = -globalFogParams[0].x + r0.y;
  r1.x = max(0, r1.x);
  r0.y = r1.x / r0.y;
  r0.xyzw = v2.xzyz * r0.xyxx;
  r1.y = globalFogParams[2].z * r0.y;
  r0.y = cmp(0.00999999978 < abs(r0.y));
  r1.z = -1.44269502 * r1.y;
  r1.z = exp2(r1.z);
  r1.z = 1 + -r1.z;
  r1.y = r1.z / r1.y;
  r0.y = r0.y ? r1.y : 1;
  r1.y = globalFogParams[1].w * r1.x;
  r0.y = r1.y * r0.y;
  r0.y = min(1, r0.y);
  r0.y = 1.44269502 * r0.y;
  r0.y = exp2(r0.y);
  r0.y = min(1, r0.y);
  r0.y = 1 + -r0.y;
  r1.y = -r0.y * globalFogParams[2].y + 1;
  r0.y = globalFogParams[2].y * r0.y;
  r1.z = saturate(dot(r0.xzw, globalFogParams[3].xyz));
  r0.x = saturate(dot(r0.xzw, globalFogParams[4].xyz));
  r0.x = log2(r0.x);
  r0.x = globalFogParams[4].w * r0.x;
  r0.x = exp2(r0.x);
  r0.z = log2(r1.z);
  r0.z = globalFogParams[3].w * r0.z;
  r0.z = exp2(r0.z);
  r2.xyz = globalFogColorMoon.xyz + -globalFogColorE.xyz;
  r2.xyz = r0.xxx * r2.xyz + globalFogColorE.xyz;
  r3.xyz = globalFogColor.xyz + -r2.xyz;
  r0.xzw = r0.zzz * r3.xyz + r2.xyz;
  r0.xzw = -globalFogColorN.xyz + r0.xzw;
  r1.z = -globalFogParams[1].z * r1.x;
  r1.x = -globalFogParams[2].x + r1.x;
  r1.x = max(0, r1.x);
  r1.xy = globalFogParams[1].xy * r1.xy;
  r1.x = 1.44269502 * r1.x;
  r1.x = exp2(r1.x);
  r1.x = 1 + -r1.x;
  r0.y = saturate(r1.y * r1.x + r0.y);
  r0.y = v2.w * r0.y;
  r1.x = 1.44269502 * r1.z;
  r1.x = exp2(r1.x);
  r1.x = 1 + -r1.x;
  r0.xzw = r1.xxx * r0.xzw + globalFogColorN.xyz;
  r2.x = globalFogColor.w + -r0.x;
  r2.y = globalFogColorE.w + -r0.z;
  r2.z = globalFogColorN.w + -r0.w;
  r0.xzw = r1.yyy * r2.xyz + r0.xzw;
  r0.xzw = -v1.xyz + r0.xzw;
  r0.xyz = r0.yyy * r0.xzw + v1.xyz;
  o0.xyz = globalScalars3.zzz * r0.xyz;
  o0.w = 1;
  return;
}