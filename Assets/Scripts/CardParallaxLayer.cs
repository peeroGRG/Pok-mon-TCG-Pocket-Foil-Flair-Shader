using UnityEngine;
public class CardParallaxLayer : MonoBehaviour
{
    [Header("References")]
    [Tooltip("The card (parent) that tilts. Leave empty to use this object's parent.")]
    [SerializeField] private Transform card;
    [SerializeField] private Camera mainCamera;

    [Header("Parallax")]
    [Tooltip("How far in front of the art this layer is, in the card's local units. Negative = behind.")]
    [SerializeField] private float height = 0.15f;
    [Tooltip("Multiplies the shift to exaggerate the effect (match the shader's Parallax Gain).")]
    [SerializeField] private float gain = 1.5f;
    [Tooltip("Largest shift allowed in card local units, so the character never drifts off the card.")]
    [SerializeField] private float maxOffset = 0.12f;
    [Tooltip("Flip the shift direction if it moves the wrong way for your setup.")]
    [SerializeField] private bool invert = false;

    [Header("Extra depth (optional)")]
    [Tooltip("Grows the layer slightly when the card tilts, which makes it feel like it floats toward you.")]
    [SerializeField] private float scalePop = 0.03f;

    [Header("Smoothing")]
    [SerializeField] private float smoothTime = 0.06f;

    private Vector3 baseLocalPosition;
    private Vector3 baseLocalScale;
    private Vector2 currentOffset;
    private Vector2 offsetVelocity;

    private void Awake()
    {
        if (card == null)
            card = transform.parent;
        if (mainCamera == null)
            mainCamera = Camera.main;

        baseLocalPosition = transform.localPosition;
        baseLocalScale = transform.localScale;
    }

    private void OnDisable()
    {
        transform.localPosition = baseLocalPosition;
        transform.localScale = baseLocalScale;
        currentOffset = Vector2.zero;
        offsetVelocity = Vector2.zero;
    }

    private void LateUpdate()
    {
        if (card == null || mainCamera == null)
            return;

        Vector3 toCamera = mainCamera.transform.position - card.position;
        Vector3 v = card.InverseTransformDirection(toCamera).normalized;

        Vector2 tilt = new Vector2(v.x, v.y) / Mathf.Max(Mathf.Abs(v.z), 0.2f);

        Vector2 target = -tilt * (height * gain) * (invert ? -1f : 1f);
        target = Vector2.ClampMagnitude(target, maxOffset);

        currentOffset = Vector2.SmoothDamp(currentOffset, target, ref offsetVelocity, smoothTime);

        transform.localPosition = baseLocalPosition + new Vector3(currentOffset.x, currentOffset.y, 0f);

        float pop = 1f + Mathf.Clamp01(tilt.magnitude) * scalePop;
        transform.localScale = baseLocalScale * pop;
    }
}
