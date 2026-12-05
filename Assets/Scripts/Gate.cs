using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class Gate : MonoBehaviour
{
    public Game target;
    public List<Game> AccessibleBy;
    public float screenX;
    public float screenY;
    // Start is called before the first frame update
    void Start()
    {
    }

    // Update is called once per frame
    void Update()
    {
        
    }

    public Game ReturnTarget()
    {
        return target;
    }

    public bool IsAccessibleBy(Game game)
    {
        return AccessibleBy.Contains(game);
    }
}
