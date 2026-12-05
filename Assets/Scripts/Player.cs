using System.Collections;
using System.Collections.Generic;
using System.Diagnostics;
using UnityEngine;

public class Player : MonoBehaviour
{
    public Game parent;
    public bool translatePlayer;
    // Start is called before the first frame update
    void Start()
    {
        
    }

    // Update is called once per frame
    void Update()
    {
        
    }

    void OnTriggerEnter(Collider other)
    {
        Gate gate = other.gameObject.GetComponentInChildren<Gate>();
        Game destination = gate.ReturnTarget();
        UnityEngine.Debug.Log(destination.name);
        if(destination != parent && parent.IsCurrentlyPlaying && gate.IsAccessibleBy(parent))
        {
            parent.leaveScreen();
            if (translatePlayer)
            {
                destination.TranslatePlayer(new Vector3(gate.screenX, gate.screenY, 0f));
            }
            destination.startScreen();
        }   
    }
}
