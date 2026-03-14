Shader "Custom/ExplosionRender"
{
    Properties
    {
        _Color ("Color", Color) = (1,1,1,1)
        
    }

    SubShader
    {
        Tags { "RenderType"="Opaque" }

        Pass
        {
            CGPROGRAM

            #pragma vertex vert
            #pragma geometry geom
            #pragma fragment frag

            #include "UnityCG.cginc"

            float4 _Color;
            float _Started;

            struct TriangleData
            {
                float3 positionOffset;
                float3 velocity;
                float scale;
                float lifetime;
                float active;
            };

            StructuredBuffer<TriangleData> triangleBuffer;

            struct appdata
            {
                float4 vertex : POSITION;
            };

            struct v2g
            {
                float4 pos : POSITION;
            };

            struct g2f
            {
                float4 pos : SV_POSITION;
            };

            v2g vert(appdata v)
            {
                v2g o;
                o.pos = v.vertex;
                return o;
            }

            [maxvertexcount(3)]
            void geom(triangle v2g input[3], uint primID : SV_PrimitiveID, inout TriangleStream<g2f> triStream)
            {
                TriangleData tri = triangleBuffer[primID];

                
                

                
                for (int i = 0; i < 3; i++)
                {
                    g2f o;

                    input[i].pos.xyz += tri.positionOffset;


                    
                }
                float3 triCenter = (input[0].pos.xyz + input[1].pos.xyz + input[2].pos.xyz) / 3;
                
                //Had to seperate position and scale since position of each vertex would move and scale creating a weird effect
                for (int i = 0; i < 3; i++)
                {
                    g2f o;
                    float3 pos = input[i].pos.xyz;
                    pos = triCenter + (pos - triCenter) * tri.scale;
                    o.pos = UnityObjectToClipPos(float4(pos,1));
                    triStream.Append(o);
                }
            }

            float4 frag(g2f i) : SV_Target
            {
                return _Color;
            }

            ENDCG
        }
    }
}