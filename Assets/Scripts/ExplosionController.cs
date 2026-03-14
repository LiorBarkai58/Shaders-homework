using System;
using UnityEngine;

namespace DefaultNamespace
{
    public class ExplosionController : MonoBehaviour
    {
        private static readonly int ExplosionAmount = Shader.PropertyToID("_ExplosionAmount");
        [SerializeField] private MeshRenderer renderer;

        private void Update()
        {
            renderer.material.SetFloat(ExplosionAmount, Mathf.PingPong(Time.time, 1));
        }
    }
}