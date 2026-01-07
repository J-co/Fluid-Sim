using System;
using System.Runtime.InteropServices;
using Unity.Mathematics;



    // Serializable for editor display; Sequential ensures predictable memory layout for GPU upload.
    [Serializable]
    [StructLayout(LayoutKind.Sequential)]
    public struct ParticleProperty
    {
        public float Mass;
        public float Colour;
        public float RestDensityRef;
        public float RestDensityVar;
        public float2 PressureMultipliers; // x = pressureMultiplier, y = nearPressureMultiplier
        public float ViscosityStrength;
        public float Temperature;
        public float ThermalExpansionCoefficient;

        public float SmoothingRadius;
        public int ParticlePerKernel;

}
