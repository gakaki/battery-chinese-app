package com.unicom.online.account.kernel;

/* JADX INFO: loaded from: classes2.dex */
public final class ak {
    public static Boolean a(String str) {
        return (str == null || str.length() == 0 || str.trim().length() == 0 || "null".equals(str) || str.equals("")) ? Boolean.FALSE : Boolean.TRUE;
    }
}
