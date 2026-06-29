package com.amap.api.services.route;

import com.amap.api.services.core.LatLonPoint;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class ElecConsumeInfo {

    /* JADX INFO: renamed from: a */
    private int f3651a;

    /* JADX INFO: renamed from: b */
    private int f3652b;

    /* JADX INFO: renamed from: c */
    private LatLonPoint f3653c;

    /* JADX INFO: renamed from: d */
    private List<Integer> f3654d = new ArrayList();

    public int getConsumeEnergy() {
        return this.f3651a;
    }

    public List<Integer> getLeftEnergy() {
        return this.f3654d;
    }

    public LatLonPoint getRunOutPoint() {
        return this.f3653c;
    }

    public int getRunOutStepIndex() {
        return this.f3652b;
    }

    public void setConsumeEnergy(int i) {
        this.f3651a = i;
    }

    public void setLeftEnergy(List<Integer> list) {
        this.f3654d = list;
    }

    public void setRunOutPoint(LatLonPoint latLonPoint) {
        this.f3653c = latLonPoint;
    }

    public void setRunOutStepIndex(int i) {
        this.f3652b = i;
    }
}
