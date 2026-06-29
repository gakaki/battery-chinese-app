package com.autonavi.base.p001ae.gmap;

import io.dcloud.feature.p053gg.dcloud.ADSim;

/* JADX INFO: loaded from: classes.dex */
public class GLEngineIDController {
    private static final String TAG = "GLEngineIDController";
    private static GLEngineIDController sController = new GLEngineIDController();
    private int engineIDIndex = ADSim.INTISPLSH;

    public static GLEngineIDController getController() {
        return sController;
    }

    private GLEngineIDController() {
    }

    public synchronized int generate() {
        int i;
        i = this.engineIDIndex + 1;
        this.engineIDIndex = i;
        return i;
    }
}
