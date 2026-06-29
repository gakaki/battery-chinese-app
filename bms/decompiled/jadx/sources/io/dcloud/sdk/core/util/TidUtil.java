package io.dcloud.sdk.core.util;

import io.dcloud.sdk.core.p097b.C2649a;

/* JADX INFO: loaded from: classes.dex */
public class TidUtil {
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:112:0x012e  */
    /* JADX WARN: Removed duplicated region for block: B:171:0x01ae  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x005c  */
    /* JADX WARN: Removed duplicated region for block: B:205:0x01fb  */
    /* JADX WARN: Removed duplicated region for block: B:258:0x026e  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x009d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String getTid(String str, int i) {
        if (!C2649a.m7407b().m7410a(str)) {
            return str + i;
        }
        if (i == 1) {
            str.hashCode();
            str.hashCode();
            switch (str) {
                case "bd":
                    return "131";
                case "gg":
                    return "1220";
                case "gm":
                    return "132";
                case "hw":
                    return "130";
                case "ks":
                    return "75";
                case "pg":
                    return "1221";
                case "csj":
                    return "68";
                case "gdt":
                    return "67";
                case "sgm":
                    return "110";
                default:
                    return "";
            }
        }
        if (i == 4) {
            str.hashCode();
            str.hashCode();
            switch (str) {
                case "bd":
                    return "78";
                case "gg":
                    return "1200";
                case "gm":
                    return "79";
                case "hw":
                    return "77";
                case "ks":
                    return "76";
                case "pg":
                    return "1201";
                case "csj":
                    return "73";
                case "gdt":
                    return "72";
                default:
                    return "";
            }
        }
        if (i == 7) {
            str.hashCode();
            str.hashCode();
            switch (str) {
                case "gm":
                    return "96";
                case "ks":
                    return "95";
                case "csj":
                    return "94";
                case "gdt":
                    return "93";
                case "sgm":
                    return "97";
                default:
                    return "";
            }
        }
        if (i == 15) {
            str.hashCode();
            str.hashCode();
            switch (str) {
                case "bd":
                    return "127";
                case "gg":
                    return "1230";
                case "gm":
                    return "128";
                case "hw":
                    return "126";
                case "ks":
                    return "125";
                case "pg":
                    return "1231";
                case "csj":
                    return "124";
                case "gdt":
                    return "123";
                case "sgm":
                    return "129";
                default:
                    return "";
            }
        }
        if (i != 9) {
            if (i != 10) {
                return "";
            }
            str.hashCode();
            str.hashCode();
            switch (str) {
                case "gm":
                    return "106";
                case "ks":
                    return "105";
                case "csj":
                    return "104";
                case "gdt":
                    return "103";
                default:
                    return "";
            }
        }
        str.hashCode();
        str.hashCode();
        switch (str) {
            case "bd":
                return "88";
            case "gg":
                return "1210";
            case "gm":
                return "89";
            case "hw":
                return "87";
            case "ks":
                return "85";
            case "pg":
                return "1211";
            case "wm":
                return "140";
            case "csj":
                return "84";
            case "gdt":
                return "83";
            case "sgm":
                return "86";
            default:
                return "";
        }
    }
}
