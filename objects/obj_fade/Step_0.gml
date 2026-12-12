switch(state)
{
    case FADE_STATE.FADE_OUT:

        alpha += 0.05;

        if(alpha >= 1)
        {
            alpha = 1;

            if(is_callable(callback))
            {
                callback();
            }

            state = FADE_STATE.IDLE;
        }

    break;

    case FADE_STATE.FADE_IN:

        alpha -= 0.05;

        if(alpha <= 0)
        {
            alpha = 0;
            state = FADE_STATE.IDLE;
        }

    break;
}