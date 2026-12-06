using UnityEngine;
using UnityEngine.InputSystem;
[RequireComponent(typeof(BoxCollider))]
public class CardTilt : MonoBehaviour
{
    [Header("References")]
    [SerializeField] private Camera mainCamera;

    [Header("Hover (mouse only)")]
    [SerializeField] private bool enableMouseHover = true;
    [SerializeField] private float maxHoverTilt = 15f;

    [Header("Drag (touch and mouse button)")]
    [Tooltip("Degrees of rotation for a drag across the full screen height.")]
    [SerializeField] private float dragDegreesPerScreenHeight = 140f;
    [Tooltip("Extra sensitivity for touch only (1 = same as mouse drag). Raise this if swiping feels sluggish.")]
    [SerializeField] private float touchSensitivityMultiplier = 2.5f;
    [Tooltip("Maximum tilt angle while dragging.")]
    [SerializeField] private float maxDragTilt = 40f;
    [Tooltip("Flip the direction the card tilts when you drag.")]
    [SerializeField] private bool invertDrag = false;

    [Header("Spring")]
    [Tooltip("Higher = snappier.")]
    [SerializeField] private float stiffness = 120f;
    [Tooltip("Lower = more bounce when letting go. Roughly 2 * sqrt(stiffness) is no bounce at all.")]
    [SerializeField] private float damping = 16f;

    private BoxCollider cardCollider;
    private Quaternion initialRotation;

    private Vector2 tilt;
    private Vector2 tiltVelocity;
    private Vector2 dragTilt;
    private bool dragging;

    private void Awake()
    {
        cardCollider = GetComponent<BoxCollider>();

        if (mainCamera == null)
            mainCamera = Camera.main;

        initialRotation = transform.localRotation;
    }

    private void OnDisable()
    {
        dragging = false;
        tilt = Vector2.zero;
        tiltVelocity = Vector2.zero;
        transform.localRotation = initialRotation;
    }

    private void Update()
    {
        if (mainCamera == null)
            return;

        ReadPointer(out bool hasPointer, out bool pressed, out bool pressedThisFrame,
                    out bool isTouch, out Vector2 position, out Vector2 delta);

        Vector2 target = Vector2.zero;

        if (hasPointer)
        {
            if (pressedThisFrame && RaycastCard(position, out _))
            {
                dragging = true;
                dragTilt = tilt;
            }

            if (!pressed)
                dragging = false;

            if (dragging)
            {
                float k = dragDegreesPerScreenHeight / Mathf.Max(Screen.height, 1);
                float sign = invertDrag ? -1f : 1f;
                if (isTouch)
                    k *= touchSensitivityMultiplier;

                dragTilt += delta * (k * sign);
                dragTilt = Vector2.ClampMagnitude(dragTilt, maxDragTilt);
                target = dragTilt;
            }
            else if (!isTouch && enableMouseHover && RaycastCard(position, out Vector2 local))
            {
                target = local * maxHoverTilt;
            }
        }
        else
        {
            dragging = false;
        }

        float dt = Mathf.Min(Time.deltaTime, 1f / 30f);
        tiltVelocity += (target - tilt) * (stiffness * dt);
        tiltVelocity *= Mathf.Exp(-damping * dt);
        tilt += tiltVelocity * dt;

        transform.localRotation = initialRotation * Quaternion.Euler(-tilt.y, tilt.x, 0f);
    }

    private void ReadPointer(out bool hasPointer, out bool pressed, out bool pressedThisFrame,
                             out bool isTouch, out Vector2 position, out Vector2 delta)
    {
        hasPointer = false;
        pressed = false;
        pressedThisFrame = false;
        isTouch = false;
        position = Vector2.zero;
        delta = Vector2.zero;

        var touchscreen = Touchscreen.current;
        if (touchscreen != null && touchscreen.primaryTouch.press.isPressed)
        {
            var touch = touchscreen.primaryTouch;
            hasPointer = true;
            isTouch = true;
            pressed = true;
            pressedThisFrame = touch.press.wasPressedThisFrame;
            position = touch.position.ReadValue();
            delta = touch.delta.ReadValue();
            return;
        }

        var mouse = Mouse.current;
        if (mouse != null)
        {
            hasPointer = true;
            pressed = mouse.leftButton.isPressed;
            pressedThisFrame = mouse.leftButton.wasPressedThisFrame;
            position = mouse.position.ReadValue();
            delta = mouse.delta.ReadValue();
        }
    }

    private bool RaycastCard(Vector2 screenPoint, out Vector2 local)
    {
        local = Vector2.zero;

        Ray ray = mainCamera.ScreenPointToRay(screenPoint);
        if (!Physics.Raycast(ray, out RaycastHit hit) || hit.collider != cardCollider)
            return false;

        Vector3 p = transform.InverseTransformPoint(hit.point);
        local.x = Mathf.Clamp(p.x / (cardCollider.size.x * 0.5f), -1f, 1f);
        local.y = Mathf.Clamp(p.y / (cardCollider.size.y * 0.5f), -1f, 1f);
        return true;
    }
}