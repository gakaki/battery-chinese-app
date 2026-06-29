package com.bun.miitmdid.p005c;

/* JADX INFO: renamed from: com.bun.miitmdid.c.a */
/* JADX INFO: loaded from: classes.dex */
public enum EnumC1203a {
    UNSUPPORT(-1, "unsupport"),
    HUA_WEI(0, "HUAWEI"),
    XIAOMI(1, "Xiaomi"),
    VIVO(2, "vivo"),
    OPPO(3, "oppo"),
    MOTO(4, "motorola"),
    LENOVO(5, "lenovo"),
    ASUS(6, "asus"),
    SAMSUNG(7, "samsung"),
    MEIZU(8, "meizu"),
    NUBIA(10, "nubia"),
    ZTE(11, "ZTE"),
    ONEPLUS(12, "OnePlus"),
    BLACKSHARK(13, "blackshark"),
    FREEMEOS(30, "freemeos"),
    SSUIOS(31, "ssui");


    /* JADX INFO: renamed from: a */
    private String f4495a;

    EnumC1203a(int i, String str) {
        this.f4495a = str;
    }

    /* JADX INFO: renamed from: a */
    public static native EnumC1203a m4832a(String str);

    public static native EnumC1203a valueOf(String str);

    public static native EnumC1203a[] values();
}
