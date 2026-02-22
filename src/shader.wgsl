@fragment
fn triangle_color() -> @location(0) vec4<f32> {
    return vec4<f32>(1.0, 0.3, 0.6, 0.6);
}

struct InstanceInput {
    @location(1) position: vec4<f32>,
    @location(2) scale: vec2<f32>,
    @location(3) color: vec4<f32>
};


@vertex
fn rect(@builtin(vertex_index) i: u32, instance: InstanceInput) -> @builtin(position) vec4<f32> {
    // Access vec4 components as array indices
    let bl = vec2(instance.position[0], instance.position[1]); // bottom-left
    let tr = vec2(instance.position[2], instance.position[3]); // top-right

    // Generate positions for the 4 vertices
    var positions = array<vec2<f32>, 4>(
        bl,               // bottom-left
        vec2(tr.x, bl.y), // bottom-right
        vec2(bl.x, tr.y), // top-left
        tr                // top-right
    );

    return vec4<f32>(positions[i], 0.0, 1.0);
}