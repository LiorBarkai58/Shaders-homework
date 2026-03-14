using DefaultNamespace;
using UnityEngine;

public class ComputeExplosion : MonoBehaviour
{

    public ComputeShader computeShader;
    public Material renderMaterial;
    public Material explosionMaterial;
    public MeshFilter meshFilter;
    public MeshRenderer meshRenderer;

    ComputeBuffer triangleBuffer;

    int kernel;
    int triangleCount;

    void Start()
    {
        Mesh mesh = meshFilter.mesh;

        meshRenderer.sharedMaterial = explosionMaterial;
        renderMaterial = explosionMaterial;
        triangleCount = mesh.triangles.Length / 3;

        int stride = sizeof(float) * 9;

        triangleBuffer = new ComputeBuffer(triangleCount, stride);

        TriangleData[] data = new TriangleData[triangleCount];

        for (int i = 0; i < triangleCount; i++)
        {
            data[i].positionOffset = Vector3.zero;

            data[i].velocity = Random.onUnitSphere * Random.Range(2f, 6f);

            data[i].lifetime = Random.Range(2f, 4f);

            data[i].active = 1f;

            data[i].scale = 1;
        }

        triangleBuffer.SetData(data);

        kernel = computeShader.FindKernel("CSMain");

        computeShader.SetBuffer(kernel, "triangleBuffer", triangleBuffer);

        renderMaterial.SetBuffer("triangleBuffer", triangleBuffer);
    }

    void Update()
    {
        computeShader.SetFloat("deltaTime", Time.deltaTime);

        int threadGroups = Mathf.CeilToInt(triangleCount / 64f);

        computeShader.Dispatch(kernel, threadGroups, 1, 1);
    }

    void OnDestroy()
    {
        if (triangleBuffer != null)
            triangleBuffer.Release();
    }
}