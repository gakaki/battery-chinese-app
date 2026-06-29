package com.amap.api.services.core;

/* JADX INFO: loaded from: classes.dex */
public class SuggestionCity {

    /* JADX INFO: renamed from: a */
    private String f3311a;

    /* JADX INFO: renamed from: b */
    private String f3312b;

    /* JADX INFO: renamed from: c */
    private String f3313c;

    /* JADX INFO: renamed from: d */
    private int f3314d;

    public String getAdCode() {
        return this.f3313c;
    }

    public String getCityCode() {
        return this.f3312b;
    }

    public String getCityName() {
        return this.f3311a;
    }

    public int getSuggestionNum() {
        return this.f3314d;
    }

    public void setAdCode(String str) {
        this.f3313c = str;
    }

    public void setCityCode(String str) {
        this.f3312b = str;
    }

    public void setCityName(String str) {
        this.f3311a = str;
    }

    public void setSuggestionNum(int i) {
        this.f3314d = i;
    }

    protected SuggestionCity() {
    }

    public SuggestionCity(String str, String str2, String str3, int i) {
        this.f3311a = str;
        this.f3312b = str2;
        this.f3313c = str3;
        this.f3314d = i;
    }
}
