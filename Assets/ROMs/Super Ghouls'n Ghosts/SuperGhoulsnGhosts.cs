using System.Collections;
using System.Collections.Generic;
using System.Collections.Specialized;
using System.Diagnostics;
using UnityEngine;
using UnityHawk;

public class SuperGhoulsnGhosts : Game
{
    public Rigidbody rb;
    public bool deathFlag;
    // Start is called before the first frame update
    void Start()
    {
        emulator.RegisterLuaCallback("LuaCallback", OnLuaCallback);
        deathFlag = false;
    }

    // Update is called once per frame
    void Update()
    {
        rb.MovePosition(new Vector3(transform.position.x + xPos, transform.position.y + yPos, 0f));
        if (deathFlag)
        {
            deathFlag = false;
            emulator.LoadState(emulator.saveStateFile);
        }
    }

    string OnLuaCallback(string arg)
    {
        if(arg != null && arg != "" && IsCurrentlyPlaying)
        {
            string[] msg = arg.Split('|');
            if (msg[2] == "Death")
            {
                deathFlag = true;
            }
            xPos = float.Parse(msg[0]) - 128.0f;
            yPos = -float.Parse(msg[1]) + 128.0f;
        }
        string s = (IsCurrentlyPlaying ? "1" : "0") + "|" + (xPos + 128.0f).ToString() + "|" + (-1 * (yPos - 128.0f)).ToString();
        return s;
    }

    
}
