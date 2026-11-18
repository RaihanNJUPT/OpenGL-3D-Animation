#pragma once
#pragma once

#include <glm/glm.hpp>
#include <glm/gtc/matrix_transform.hpp>

class Camera
{
public:
    glm::vec3 Position;
    glm::vec3 Front;
    glm::vec3 Up;

    Camera(glm::vec3 position = glm::vec3(0.0f, 0.0f, 3.0f))
        : Position(position),
        Front(glm::vec3(0.0f, 0.0f, -1.0f)),
        Up(glm::vec3(0.0f, 1.0f, 0.0f))
    {
    }

    glm::mat4 GetViewMatrix() const
    {
        return glm::lookAt(Position, Position + Front, Up);
    }
};