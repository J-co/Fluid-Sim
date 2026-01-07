//const float Poly6ScalingFactor;
//const float SpikyPow3ScalingFactor;
//const float SpikyPow2ScalingFactor;
//const float SpikyPow3DerivativeScalingFactor;
//const float SpikyPow2DerivativeScalingFactor;





float SmoothingKernelPoly6(float dst, float radius)
{
	if (dst < radius)
	{
		float v = radius * radius - dst * dst;
		
        float Poly6ScalingFactor = 4.0 / (3.14159265 * pow(radius, 8));
		return v * v * v * Poly6ScalingFactor;
	}
	return 0;
}

float SpikyKernelPow3(float dst, float radius)
{
	if (dst < radius)
	{
		float v = radius - dst;
        float SpikyPow3ScalingFactor = 10.0 / (3.14159265 * pow(radius, 5));
		return v * v * v * SpikyPow3ScalingFactor;
	}
	return 0;
}

float SpikyKernelPow2(float dst, float radius)
{
	if (dst < radius)
	{
		float v = radius - dst;
        float SpikyPow2ScalingFactor = 6.0 / (3.14159265 * pow(radius, 4));
		return v * v * SpikyPow2ScalingFactor;
	}
	return 0;
}

float DerivativeSpikyPow3(float dst, float radius)
{
	if (dst <= radius)
	{
		float v = radius - dst;
        float SpikyPow3DerivativeScalingFactor = 30.0 / (pow(radius, 5) * 3.14159265);
		return -v * v * SpikyPow3DerivativeScalingFactor;
	}
	return 0;
}

float DerivativeSpikyPow2(float dst, float radius)
{
	if (dst <= radius)
	{
		float v = radius - dst;
        float SpikyPow2DerivativeScalingFactor = 12.0 / (pow(radius, 4) * 3.14159265);
		return -v * SpikyPow2DerivativeScalingFactor;
	}
	return 0;
}
