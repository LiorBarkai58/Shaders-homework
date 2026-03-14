Shader "Custom/TriangleExplosion"
{
    Properties
    {
        _ExplosionAmount ("ExplosionAmount", Float) = 0
    }
    SubShader
    {
        Pass
        {
            CGPROGRAM

            #pragma vertex vert
            #pragma geometry geom
            #pragma fragment frag

            #include "UnityCG.cginc"
            float _ExplosionAmount;
            struct appdata
            {
                float4 vertex : POSITION;
            };

            struct v2g
            {
                float3 pos : TEXCOORD0;
            };

            struct g2f
            {
                float4 pos : SV_POSITION;
            };

            v2g vert(appdata v)
            {
                v2g o;
                o.pos = v.vertex.xyz;
                return o;
            }

            [maxvertexcount(3)]
            void geom(triangle v2g input[3], inout TriangleStream<g2f> triStream)
            {
                g2f o;

                float3 p0 = input[0].pos;
                float3 p1 = input[1].pos;
                float3 p2 = input[2].pos;
                float3 edge1 = p1 - p0;
                float3 edge2 = p2 - p0;
                float3 normal = normalize(cross(edge1, edge2));
                
                for (int i = 0; i < 3; i++)
                {
                    o.pos = UnityObjectToClipPos(float4(input[i].pos + normal * _ExplosionAmount, 1));
                    triStream.Append(o);
                }
            }

            fixed4 frag(g2f i) : SV_Target
            {
                return fixed4(1,1,1,1);
            }

            ENDCG
        }
    }
}