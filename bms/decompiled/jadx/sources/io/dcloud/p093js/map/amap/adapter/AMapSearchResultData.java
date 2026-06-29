package io.dcloud.p093js.map.amap.adapter;

/* JADX INFO: loaded from: classes2.dex */
public class AMapSearchResultData {
    public String endCity;
    private boolean isError = false;
    public Object pEnd;
    public Object pStart;
    public String startCity;
    public int type;

    public void setError(boolean isError) {
        this.isError = isError;
    }

    public AMapSearchResultData(int type, Object pStart, String startCity, Object pEnd, String endCity) {
        this.type = type;
        this.pStart = pStart;
        this.startCity = startCity;
        this.pEnd = pEnd;
        this.endCity = endCity;
    }
}
