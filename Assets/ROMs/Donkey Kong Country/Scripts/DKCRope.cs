using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityHawk;

public class DKCRope : Game
{
    public Rigidbody rb;

    // Start is called before the first frame update
    void Start()
    {
        emulator.RegisterLuaCallback("LuaCallback", OnLuaCallback);
        rectTransform = GetComponent<RectTransform>();
    }

    // Update is called once per frame
    void Update()
    {
        rb.position = new Vector3(transform.position.x + xPos * rectTransform.localScale.x, transform.position.y + yPos*rectTransform.localScale.y, 0f);
    }

    string OnLuaCallback(string arg)
    {
        if (arg != null && arg != "")
        {
            string[] msg = arg.Split('|');
            xPos = float.Parse(msg[0]) - 78.0f;
            yPos = -float.Parse(msg[1]) + 168.0f;
        }
        string s = (IsCurrentlyPlaying ? "1" : "0") + "|" + (xPos - 100.0f).ToString() + "|" + (-1 * yPos - 128.0f).ToString();
        return s;
    }
}
