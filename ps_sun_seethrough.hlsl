// ---- Created with 3Dmigoto v1.2.45 on Tue Feb 17 12:03:13 2026



// 3Dmigoto declarations
#define cmp -
Texture1D<float4> IniParams : register(t120);
Texture2D<float4> StereoParams : register(t125);


void main( 
  float4 v0 : SV_Position0,
  float4 v1 : TEXCOORD0,
  out float4 o0 : SV_Target0)
{
  o0.xyzw = float4(0,0,0.5,1);
  return;
}