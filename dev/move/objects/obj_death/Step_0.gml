if (tweenActive) {
	tweenTimer++;

    var elapsedFrames = tweenTimer / tweenTime;
    elapsedFrames = clamp(elapsedFrames, 0, 1);

    elapsedFrames = 1 - power(1 - elapsedFrames, 3);

    x = lerp(tweenStartX, tweenStopX, elapsedFrames);
    y = lerp(tweenStartY, tweenStopY, elapsedFrames);

    if (elapsedFrames >= 1) {
        tweenActive = false;
        x = tweenStopX;
        y = tweenStopY;
    }
}