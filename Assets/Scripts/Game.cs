using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityHawk;

public class Game : MonoBehaviour
{
    public Emulator emulator;
    public bool IsCurrentlyPlaying;
    public BasicInputProvider basicInputProvider;
    public BasicInputProvider basicInputProviderDisabled;
    public float xPos, yPos, transformedxPos, transformedyPos;
    public RectTransform rectTransform;
    public bool IsPlayerBeingTransformed;
    public ControlsObject ControlsForWhenCurrentlyPlaying;
    public ControlsObject ControlsForWhenNotCurrentlyPlaying;
    // Start is called before the first frame update
    void Start()
    {
        xPos = 0f;
        yPos = 0f;
        IsPlayerBeingTransformed = false;

    }

    // Update is called once per frame
    void Update()
    {

    }

    public void TranslatePlayer(Vector3 pos)
    {
        transformedxPos = pos.x;
        transformedyPos = pos.y;
        IsPlayerBeingTransformed = true;
        UnityEngine.Debug.LogError(xPos + " " + yPos);
    }

    public void startScreen()
    {

        emulator.passInputFromUnity = true;
        IsCurrentlyPlaying = true;

    }

    public void leaveScreen()
    {
        if (!IsCurrentlyPlaying) return;
        IsCurrentlyPlaying = false;
        emulator.passInputFromUnity = false;

    }
}
