bool check_float(float detection, float target) {
    return abs(detection - target) < 0.01;
}

bool check_rgb(vec3 detection, vec3 target) {
    return check_float(detection.r, target.r) && check_float(detection.g, target.g) && check_float(detection.b, target.b);
}

bool try_swap(vec3 inColor, out vec3 outColor) {
    if (check_rgb(inColor, vec3(0.0, 0.0, 168.0) / 255.0)) {
        outColor = vec3(113.0, 105.0, 190.0) / 255.0;
        return true;
    }
    if (check_rgb(inColor, vec3(0.0, 168.0, 168.0) / 255.0)) {
        outColor = vec3(123.0, 166.0, 251.0) / 255.0;
        return true;
    }
    outColor = inColor;
    return false;
}
