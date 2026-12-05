using System.Collections;
using System.Collections.Generic;
using System.Diagnostics;
using UnityEngine;
using UnityHawk;

public class DKC :Game
{
    public Rigidbody rb;
    private bool mark;

    // Start is called before the first frame update
    void Start()
    {
        emulator.RegisterLuaCallback("LuaCallback", OnLuaCallback);
        mark = false;
    }

    // Update is called once per frame
    void Update()
    {
        rb.position = new Vector3(transform.position.x + xPos, transform.position.y + yPos, 0f);
        if (mark)
        {
            mark = false;
            UnityEngine.Debug.Log("SENT THE GOOD INFO" + " " + transformedxPos + " " + transformedyPos);
        }
    }

    string OnLuaCallback(string arg)
    {
        if (arg != null && arg != "")
        {
            string[] msg = arg.Split('|');
            xPos = float.Parse(msg[0]) - 128.0f;
            yPos = -float.Parse(msg[1]) + 128.0f;
        }
        string s = (IsCurrentlyPlaying ? "1" : "0") + "|" + (xPos + 128.0f).ToString() + "|" + (-1 * (yPos - 128.0f)).ToString();

        if (IsPlayerBeingTransformed)
        {
            IsPlayerBeingTransformed = false;
            mark = true;
            s = (IsCurrentlyPlaying ? "2" : "0") + "|" + (transformedxPos + 128.0f).ToString() + "|" + (-1 * (transformedyPos - 128.0f)).ToString();
        }
        return s;
    }
}
