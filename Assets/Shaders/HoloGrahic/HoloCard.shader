Shader "Custom/HolographicCard"
{
    Properties
    {
        [Header(Background)]
        _BackgroundTex ("Background", 2D) = "gray" {}
        _BGTransform   ("Background  (ScaleX, ScaleY, OffsetX, OffsetY)", Vector) = (1, 1, 0, 0)
        _BGBrightness  ("Background Brightness", Range(0, 1.5)) = 0.85
        _ParallaxGain  ("Parallax Gain (multiplies all tilt-driven shifts)", Range(0, 10)) = 3
        _BGDepth       ("Background Depth (+ behind, - pops out)", Range(-0.3, 0.3)) = 0.15
        _BGZoom        ("Background Zoom (hides edges, raise with depth)", Range(1, 1.8)) = 1.3
        [NoScaleOffset] _BGDepthTex ("Background Depth Map (optional, white = near)", 2D) = "gray" {}
        [Toggle] _UseDepthTex ("Use Depth Map (real per-pixel depth)", Float) = 0
        _DepthMapStrength ("Depth Map Strength", Range(0, 0.6)) = 0.25

        [Header(Rainbow Foil Shared)]
        [Toggle] _UseRainbowTex ("Use Rainbow Texture instead of procedural", Float) = 0
        [NoScaleOffset] _RainbowTex ("Rainbow Texture (optional)", 2D) = "white" {}
        _RainbowStrength   ("Rainbow Strength", Range(0, 1)) = 0.3
        _RainbowSaturation ("Rainbow Saturation", Range(0, 1)) = 0.7
        _RainbowScale  ("Rainbow Band Scale", Range(0.5, 6)) = 2
        _RainbowShift  ("Rainbow Tilt Sensitivity", Range(0, 6)) = 2
        _LumaMask      ("Foil Follows Art Brightness", Range(0, 1)) = 0.5

        [Header(Realistic Foil Response)]
        _FoilFresnelPower ("Edge Sheen Falloff", Range(0.5, 8)) = 3.0
        _FoilEdgeStrength ("Grazing Angle Sheen", Range(0, 2)) = 0.65
        _FoilIridescence  ("View-dependent Colour Shift", Range(0, 2)) = 0.85
        _FoilSpecular     ("Soft Specular Glint", Range(0, 2)) = 0.45
        _FoilGloss        ("Specular Sharpness", Range(2, 64)) = 20
        _FoilMicroNoise   ("Foil Micro Grain", Range(0, 0.2)) = 0.035
        _FoilScratch      ("Fine Foil Scratches", Range(0, 0.3)) = 0.045
        _FoilScratchScale ("Scratch Frequency", Range(20, 400)) = 150

        [Header(Tilt Switching)]
        _FoilSwitchAngle  ("Switch Every (degrees)", Range(2, 90)) = 30
        _FoilSwitchGain   ("Angle Sensitivity (multiplier)", Range(0.5, 10)) = 1
        _FoilSwitchOffset ("Angle Offset (degrees)", Range(-90, 90)) = 0
        _FoilFade         ("Crossfade Softness (0 = hard cut)", Range(0, 0.5)) = 0.15

        // ================= SHARED FOIL SETTINGS =================
        // Both masks use the same shape and appearance settings.
        [Header(Foil Masks)]
        [NoScaleOffset] _FoilMask1 ("Foil Mask 1", 2D) = "black" {}
        [NoScaleOffset] _FoilMask2 ("Foil Mask 2", 2D) = "black" {}
        [Toggle] _FoilTile ("Repeat Shape (off = full-card mask)", Float) = 1
        _FoilDensity   ("Density (shapes across card height)", Range(2, 60)) = 12
        _FoilSize      ("Shape Size (1 = fills a cell; larger = spans cells)", Range(0.05, 3)) = 0.45
        _FoilSizeRand  ("Size Randomness", Range(0, 1)) = 0.4
        _FoilShapeAngle("Base Angle (degrees)", Range(0, 360)) = 0
        _FoilAngleRand ("Angle Randomness (1 = any angle)", Range(0, 1)) = 0.3
        _FoilPosRand   ("Position Randomness", Range(0, 1)) = 0.8
        _FoilCoverage  ("Coverage (chance a cell gets a shape)", Range(0, 1)) = 0.8

        // Separate seeds give each mask a different random layout while keeping
        // all shape properties (density, size, rotation, coverage, etc.) shared.
        _Foil1Seed ("Mask 1 Random Layout", Range(0, 100)) = 11
        _Foil2Seed ("Mask 2 Random Layout", Range(0, 100)) = 37

        [Toggle] _FoilAutoTilt ("Per-Shape Auto Tilt", Float) = 0
        _FoilTiltSpread ("Per-Shape Tilt Spread", Range(0.05, 2)) = 0.8
        _FoilShapeTiltRange ("Per-Shape Visible Range", Range(0.05, 2)) = 0.5
        _FoilStrength ("Foil Strength", Range(0, 2)) = 1
        _FoilHue      ("Foil Hue Offset", Range(0, 1)) = 0

        [Header(Foil Switching Axis)]
        _FoilAxis  ("Tilt Axis (degrees)", Range(0, 360)) = 0

        [Header(Glitter Shape)]
        [Toggle] _UseGlitterTex ("Use Glitter Texture (off = round dot)", Float) = 0
        [NoScaleOffset] _GlitterTex ("Glitter Shape (white on black or alpha)", 2D) = "white" {}
        _GlitterDensity  ("Glitter Density", Range(5, 150)) = 40
        _GlitterSize     ("Glitter Size (fraction of cell)", Range(0.05, 1)) = 0.5
        _GlitterRotate   ("Random Rotation per Sparkle", Range(0, 1)) = 0
        _GlitterSpin     ("Spin Speed", Range(-3, 3)) = 0

        [Header(Glitter Look)]
        _GlitterStrength ("Glitter Strength", Range(0, 8)) = 1.1
        _GlitterOnBG     ("Glitter Amount Outside Foil", Range(0, 1)) = 0.08
        _GlitterColorMix ("Rainbow Tint (0 = white)", Range(0, 1)) = 0.5

        [Header(Glitter Twinkle)]
        _GlitterSharp    ("Flicker Sharpness", Range(1, 30)) = 6
        _TwinkleSpeed    ("Twinkle Speed (time)", Range(0, 10)) = 2
        _TwinkleTilt     ("Twinkle Tilt Sensitivity", Range(0, 30)) = 8
        _TwinkleScale    ("Size Pulse with Twinkle", Range(0, 1)) = 0.6

        [Header(Glitter Floating)]
        _FloatAmount     ("Float Amount (wander inside cell)", Range(0, 1)) = 0.6
        _FloatSpeed      ("Float Speed", Range(0, 5)) = 0.6
        _GlitterDepth    ("Glitter Parallax Depth", Range(-0.3, 0.3)) = 0.03
        _GlitterLayerBlend ("Back Layer Amount", Range(0, 1)) = 0.7

        [Header(Card Shape)]
        _CardAspect   ("Card Aspect (width / height)", Float) = 0.714
        _CornerRadius ("Corner Radius", Range(0, 0.3)) = 0.05

        [Header(Tilt Override)]
        [Toggle] _UseTilt ("Use manual Tilt (for UI / scripts)", Float) = 0
        _Tilt ("Tilt (-1..1)", Vector) = (0, 0, 0, 0)
    }

    SubShader
    {
        Tags
        {
            "RenderType"="Transparent"
            "Queue"="Transparent"
            "RenderPipeline"="UniversalPipeline"
        }

        Pass
        {
            Name "HoloCard"
            Tags { "LightMode"="UniversalForward" }

            Blend SrcAlpha OneMinusSrcAlpha
            ZWrite Off
            Cull Off

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            TEXTURE2D(_BackgroundTex); SAMPLER(sampler_BackgroundTex);
            TEXTURE2D(_BGDepthTex);    SAMPLER(sampler_BGDepthTex);
            TEXTURE2D(_RainbowTex);    SAMPLER(sampler_RainbowTex);
            TEXTURE2D(_FoilMask1);     SAMPLER(sampler_FoilMask1);
            TEXTURE2D(_FoilMask2);     SAMPLER(sampler_FoilMask2);
            TEXTURE2D(_GlitterTex);    SAMPLER(sampler_GlitterTex);

            CBUFFER_START(UnityPerMaterial)
                float4 _BackgroundTex_ST;
                float4 _BGTransform;
                float _BGBrightness, _BGDepth, _BGZoom;
                float _ParallaxGain, _UseDepthTex, _DepthMapStrength;

                float _UseRainbowTex, _RainbowStrength, _RainbowSaturation;
                float _RainbowScale, _RainbowShift, _LumaMask;
                float _FoilFresnelPower, _FoilEdgeStrength, _FoilIridescence;
                float _FoilSpecular, _FoilGloss, _FoilMicroNoise, _FoilScratch, _FoilScratchScale;
                float _FoilSwitchAngle, _FoilSwitchGain, _FoilSwitchOffset, _FoilFade;

                float _FoilTile, _FoilDensity, _FoilSize, _FoilSizeRand, _FoilShapeAngle;
                float _FoilAngleRand, _FoilPosRand, _FoilCoverage;
                float _Foil1Seed, _Foil2Seed;
                float _FoilAutoTilt, _FoilTiltSpread, _FoilShapeTiltRange;
                float _FoilStrength, _FoilHue, _FoilAxis;

                float _UseGlitterTex, _GlitterDensity, _GlitterSize, _GlitterRotate, _GlitterSpin;
                float _GlitterStrength, _GlitterOnBG, _GlitterColorMix;
                float _GlitterSharp, _TwinkleSpeed, _TwinkleTilt, _TwinkleScale;
                float _FloatAmount, _FloatSpeed, _GlitterDepth, _GlitterLayerBlend;

                float _CardAspect, _CornerRadius;
                float _UseTilt;
                float4 _Tilt;
            CBUFFER_END

            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS   : NORMAL;
                float4 tangentOS  : TANGENT;
                float2 uv         : TEXCOORD0;
            };

            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv         : TEXCOORD0;
                float3 viewTS     : TEXCOORD1;
                float3 cardViewTS : TEXCOORD2; // constant across the whole card; used only for mask switching
            };

            Varyings vert(Attributes IN)
            {
                Varyings OUT;
                VertexPositionInputs p = GetVertexPositionInputs(IN.positionOS.xyz);
                VertexNormalInputs   n = GetVertexNormalInputs(IN.normalOS, IN.tangentOS);

                // Per-pixel view direction keeps the foil shading responsive.
                float3 viewWS = GetWorldSpaceViewDir(p.positionWS);
                OUT.viewTS = float3(dot(viewWS, n.tangentWS),
                                    dot(viewWS, n.bitangentWS),
                                    dot(viewWS, n.normalWS));

                // The mask selector must use ONE direction for the entire card.
                // Using the interpolated per-pixel viewTS for a threshold creates
                // a rectangular/banded boundary across the card surface.
                float3 cardCenterWS = TransformObjectToWorld(float3(0.0, 0.0, 0.0));
                float3 cardViewWS = GetWorldSpaceViewDir(cardCenterWS);
                OUT.cardViewTS = float3(dot(cardViewWS, n.tangentWS),
                                        dot(cardViewWS, n.bitangentWS),
                                        dot(cardViewWS, n.normalWS));

                OUT.positionCS = p.positionCS;
                OUT.uv = IN.uv;
                return OUT;
            }

            // ---------- helpers ----------
            float hash11(float2 p)
            {
                p = frac(p * float2(123.34, 456.21));
                p += dot(p, p + 45.32);
                return frac(p.x * p.y);
            }

            float2 hash22(float2 p)
            {
                float n = hash11(p);
                return float2(n, hash11(p + n + 17.17));
            }

            float3 HueToRGB(float h)
            {
                return saturate(abs(frac(h + float3(0.0, 2.0 / 3.0, 1.0 / 3.0)) * 6.0 - 3.0) - 1.0);
            }

            float2 Place(float2 uv, float4 t)
            {
                return (uv - 0.5 - t.zw) / max(t.xy, 0.0001) + 0.5;
            }

            float3 OverlayBlend(float3 baseCol, float3 blendCol)
            {
                return lerp(2.0 * baseCol * blendCol,
                            1.0 - 2.0 * (1.0 - baseCol) * (1.0 - blendCol),
                            step(0.5, baseCol));
            }

            // Hard visibility window: no fade, so a foil is either visible or hidden.
            float TiltWindow(float2 tilt, float axisDeg, float center, float range)
            {
                float a = radians(axisDeg);
                float t = dot(tilt, float2(cos(a), sin(a)));
                return step(abs(t - center), max(range, 0.0001));
            }

            // Normalized distance is used to choose exactly one foil when windows overlap.
            float TiltDistance(float2 tilt, float axisDeg, float center, float range)
            {
                float a = radians(axisDeg);
                float t = dot(tilt, float2(cos(a), sin(a)));
                return abs(t - center) / max(range, 0.0001);
            }

            float3 RainbowAt(float band)
            {
                float3 proc = HueToRGB(band);
                float3 tex  = SAMPLE_TEXTURE2D(_RainbowTex, sampler_RainbowTex, float2(frac(band), 0.5)).rgb;
                return lerp(proc, tex, _UseRainbowTex);
            }

            float Hash21(float2 p)
            {
                return frac(sin(dot(p, float2(127.1, 311.7))) * 43758.5453);
            }

            // Thin-film style colour response: hue shifts with the viewing angle,
            // while a Fresnel term concentrates the strongest sheen near card edges.
            float3 ApplyFoil(float3 col, float mask, float strength, float baseBand,
                             float hue, float luma, float3 viewTS, float2 uv)
            {
                float ndv = saturate(normalize(viewTS).z);
                float fresnel = pow(1.0 - ndv, _FoilFresnelPower);
                float viewShift = (1.0 - ndv) * _FoilIridescence;
                float3 rainbow = RainbowAt(baseBand + hue + viewShift);
                float3 tint = lerp(float3(0.5, 0.5, 0.5), rainbow, _RainbowSaturation);

                // Fine, restrained surface variation prevents the foil from looking perfectly flat.
                float grain = (Hash21(floor(uv * 900.0)) - 0.5) * 2.0;
                float scratchWave = sin((uv.x * 0.83 + uv.y * 0.17) * _FoilScratchScale
                                        + Hash21(floor(uv * 37.0)) * 6.28318);
                float scratches = smoothstep(0.82, 0.99, abs(scratchWave)) - 0.5;
                float surface = 1.0 + grain * _FoilMicroNoise + scratches * _FoilScratch;

                float m = mask * strength * surface
                        * lerp(1.0, saturate(luma * 1.5), _LumaMask);
                float foilAmount = saturate(_RainbowStrength * m * 2.0);
                float3 result = lerp(col, OverlayBlend(col, tint), foilAmount);

                // Broad grazing-angle sheen plus a compact, directional specular glint.
                float glintPhase = dot(uv - 0.5, normalize(float2(0.72, 0.38)));
                float glintCenter = 0.12 * sin(baseBand * 2.1 + hue * 6.28318);
                float glint = pow(saturate(1.0 - abs(glintPhase - glintCenter) * 3.2), _FoilGloss);
                float edgeSheen = fresnel * _FoilEdgeStrength;
                float spec = (edgeSheen + glint * _FoilSpecular) * mask * strength;
                result += rainbow * spec * 0.45;
                return result;
            }

            // ---------- tiled foil shape ----------
            float FoilShape(TEXTURE2D_PARAM(tex, samp), float2 uv, float2 tilt, float4 a, float4 b, float4 c)
            {
                float2 seedRnd = float2(frac(sin(b.w * 12.9898 + 1.3) * 43758.5453),
                                        frac(sin(b.w * 78.2330 + 7.1) * 24634.6345));
                float gridAng = seedRnd.x * 1.5708;
                float sg, cg;
                sincos(gridAng, sg, cg);
                float2 cp = (uv - 0.5) * float2(_CardAspect, 1.0);
                cp = float2(cg * cp.x - sg * cp.y, sg * cp.x + cg * cp.y);

                float2 gridShift = float2(seedRnd.y, frac(seedRnd.x * 57.3 + seedRnd.y * 31.7)) * 40.0;
                float2 g  = cp * a.x + gridShift;   // square cells
                float2 id0 = floor(g);
                float2 f   = frac(g);

                float2 seedOff = float2(floor(seedRnd.y * 997.0), floor(seedRnd.x * 911.0)) + 0.5;

                int r = clamp((int)ceil(a.y * (1.0 + a.z * 0.75) * 0.7071) + 1, 1, 5);

                float result = 0.0;

                [loop] for (int y = -r; y <= r; y++)
                {
                    [loop] for (int x = -r; x <= r; x++)
                    {
                        float2 n  = float2(x, y);
                        float2 id = id0 + n + seedOff;

                        float cov = hash11(id + 1.1);
                        if (cov <= b.z)
                        {
                            float2 tgt = (hash22(id + 53.7) * 2.0 - 1.0) * c.y;
                            float tiltVis = 1.0 - smoothstep(c.z * 0.3, c.z, distance(tilt, tgt));
                            float vis = lerp(1.0, tiltVis, c.x);

                            if (vis > 0.001)
                            {
                                float2 pos = hash22(id + 7.3);
                                float rs   = hash11(id + 19.9);
                                float ra   = hash11(id + 31.1);
                                float size = max(0.01, a.y * (1.0 + (rs * 2.0 - 1.0) * a.z * 0.75));
                                float room = max(0.5 - min(size, 1.0) * 0.5, 0.0);
                                float2 center = 0.5 + (pos - 0.5) * 2.0 * room * b.y;
                                float rot = radians(a.w) + (ra * 2.0 - 1.0) * 3.14159 * b.x - gridAng;

                                float2 p = (f - n - center) / max(size, 0.0001);
                                float s = sin(rot), cs = cos(rot);
                                p = float2(cs * p.x - s * p.y, s * p.x + cs * p.y);

                                float2 suv = p + 0.5;
                                float inside = step(0.0, suv.x) * step(suv.x, 1.0)
                                             * step(0.0, suv.y) * step(suv.y, 1.0);
                                if (inside > 0.5)
                                {
                                    half4 t = SAMPLE_TEXTURE2D_LOD(tex, samp, suv, 0);
                                    result = max(result, t.r * t.a * vis);
                                }
                            }
                        }
                    }
                }
                return result;
            }

            float FoilMaskValue(TEXTURE2D_PARAM(tex, samp), float2 uv, float2 tilt, float tile,
                                float4 a, float4 b, float4 c)
            {
                if (tile > 0.5)
                    return FoilShape(TEXTURE2D_ARGS(tex, samp), uv, tilt, a, b, c);
                half4 t = SAMPLE_TEXTURE2D_LOD(tex, samp, uv, 0);
                return t.r * t.a;
            }

            // ---------- glitter ----------
            float GlitterLayer(float2 uv, float density, float angle, float seed)
            {
                float2 g = uv * density;
                float2 id = floor(g) + seed;
                float2 f = frac(g);

                float2 rnd = hash22(id);
                float  ph1 = hash11(id + 3.7) * 6.2831;
                float  ph2 = hash11(id + 9.1) * 6.2831;

                float t = _Time.y;

                float flickerRaw = sin(ph1 + angle * _TwinkleTilt + t * _TwinkleSpeed) * 0.5 + 0.5;
                float flicker = pow(flickerRaw, _GlitterSharp);

                float room = (1.0 - _GlitterSize) * 0.5;
                float2 baseOff = (rnd * 2.0 - 1.0) * room * (1.0 - _FloatAmount);
                float2 wobble  = float2(sin(t * _FloatSpeed + ph1),
                                        cos(t * _FloatSpeed * 0.83 + ph2)) * room * _FloatAmount;
                float2 center = 0.5 + baseOff + wobble;

                // size pulses with the twinkle
                float size = _GlitterSize * lerp(1.0, 0.35 + 0.65 * flickerRaw, _TwinkleScale);

                float2 p = (f - center) / max(size, 0.0001);

                // rotation (random per sparkle + optional spin)
                float rot = (hash11(id + 5.3) * 6.2831) * _GlitterRotate + t * _GlitterSpin;
                float s = sin(rot), c = cos(rot);
                p = float2(c * p.x - s * p.y, s * p.x + c * p.y);

                float shape;
                if (_UseGlitterTex > 0.5)
                {
                    float2 suv = p + 0.5;
                    float inside = step(0.0, suv.x) * step(suv.x, 1.0) * step(0.0, suv.y) * step(suv.y, 1.0);
                    half4 gt = SAMPLE_TEXTURE2D_LOD(_GlitterTex, sampler_GlitterTex, suv, 0);
                    shape = gt.r * gt.a * inside;
                }
                else
                {
                    float d = length(p) * 2.0;
                    shape = saturate(1.0 - d);
                    shape *= shape;
                }

                return shape * flicker;
            }

            float CardMask(float2 uv)
            {
                float2 halfSize = float2(_CardAspect, 1.0) * 0.5;
                float2 p = (uv - 0.5) * float2(_CardAspect, 1.0);
                float2 q = abs(p) - (halfSize - _CornerRadius);
                float d = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - _CornerRadius;
                return 1.0 - smoothstep(-0.003, 0.003, d);
            }

            half4 frag(Varyings IN) : SV_Target
            {
                float2 uv = IN.uv;

                // ---- view / tilt vector ----
                float2 parallax = IN.viewTS.xy / max(IN.viewTS.z, 0.2);
                parallax = lerp(parallax, _Tilt.xy, _UseTilt);
                float angle = atan2(parallax.y, parallax.x) / 6.2831853;

                float2 shiftVec = parallax * _ParallaxGain;

                // ---- background ----
                float2 bgBase = (Place(uv, _BGTransform) - 0.5) / _BGZoom + 0.5;
                float2 bgUV = bgBase - shiftVec * _BGDepth;

                if (_UseDepthTex > 0.5)
                {
                    [unroll] for (int i = 0; i < 4; i++)
                    {
                        float h = SAMPLE_TEXTURE2D_LOD(_BGDepthTex, sampler_BGDepthTex, bgUV, 0).r;
                        bgUV = bgBase - shiftVec * (_BGDepth + (0.5 - h) * _DepthMapStrength);
                    }
                }

                half4 bg = SAMPLE_TEXTURE2D(_BackgroundTex, sampler_BackgroundTex, bgUV);
                float3 art = bg.rgb * _BGBrightness;
                float luma = dot(art, float3(0.299, 0.587, 0.114));

                // ---- two masks share identical shape settings and crossfade ----
                float band = (uv.x + uv.y) * 0.5 * _RainbowScale + angle * _RainbowShift;
                float m1 = 0.0, m2 = 0.0;

                float2 switchParallax = IN.cardViewTS.xy / max(IN.cardViewTS.z, 0.2);
                switchParallax = lerp(switchParallax, _Tilt.xy, _UseTilt);
                float axisRad = radians(_FoilAxis);
                // Tilt angle along the chosen axis, in degrees.
                float tiltDeg = degrees(atan(abs(dot(switchParallax, float2(cos(axisRad), sin(axisRad))))));
                tiltDeg = tiltDeg * _FoilSwitchGain + _FoilSwitchOffset;

                // Repeating wave: 0 at 0 deg, 1 at N deg, 0 at 2N deg, 1 at 3N deg ...
                // 0 = Mask 1, 1 = Mask 2.
                float phase = tiltDeg / max(_FoilSwitchAngle, 0.01);
                float wave  = 0.5 - 0.5 * cos(phase * 3.14159265);

                float fadeHalf = max(_FoilFade, 0.0001);
                float w2 = smoothstep(0.5 - fadeHalf, 0.5 + fadeHalf, wave);
                float w1 = 1.0 - w2;

                float autoTilt = (_FoilTile > 0.5) ? _FoilAutoTilt : 0.0;
                float4 foilA = float4(_FoilDensity, _FoilSize, _FoilSizeRand, _FoilShapeAngle);
                float4 foilC = float4(autoTilt, _FoilTiltSpread, _FoilShapeTiltRange, 0.0);

                if (_FoilStrength > 0.0)
                {
                    if (w1 > 0.001)
                    {
                        float4 foilB1 = float4(_FoilAngleRand, _FoilPosRand, _FoilCoverage, _Foil1Seed);
                        m1 = FoilMaskValue(TEXTURE2D_ARGS(_FoilMask1, sampler_FoilMask1), uv, parallax, _FoilTile, foilA, foilB1, foilC);
                    }
                    if (w2 > 0.001)
                    {
                        float4 foilB2 = float4(_FoilAngleRand, _FoilPosRand, _FoilCoverage, _Foil2Seed);
                        m2 = FoilMaskValue(TEXTURE2D_ARGS(_FoilMask2, sampler_FoilMask2), uv, parallax, _FoilTile, foilA, foilB2, foilC);
                    }
                }

                // Blended mask: one mask fades out while the other fades in.
                float mBlend = m1 * w1 + m2 * w2;

                float3 foiled = ApplyFoil(art, mBlend, _FoilStrength, band, _FoilHue, luma, IN.viewTS, uv);
                float foilAny = saturate(mBlend * _FoilStrength);

                // ---- glitter (two layers at different depths) ----
                float2 gUV1 = uv - shiftVec * _GlitterDepth;
                float2 gUV2 = uv - shiftVec * (_GlitterDepth * 2.0);
                float g1 = GlitterLayer(gUV1, _GlitterDensity, angle, 0.0);
                float g2 = GlitterLayer(gUV2, _GlitterDensity * 0.6, angle * 1.3, 11.0) * _GlitterLayerBlend;

                float glitterMask = lerp(_GlitterOnBG, 1.0, foilAny);
                float glitter = (g1 + g2) * _GlitterStrength * glitterMask;
                float3 glitterColor = lerp(float3(1, 1, 1), RainbowAt(band), _GlitterColorMix);

                float3 col = foiled + glitter * glitterColor;

                float alpha = CardMask(uv);
                return half4(col, alpha);
            }
            ENDHLSL
        }
    }
}