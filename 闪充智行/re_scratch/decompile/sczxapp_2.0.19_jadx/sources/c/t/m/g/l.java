package c.t.m.g;

import com.taobao.weex.ui.component.WXComponent;
import io.dcloud.common.constant.AbsoluteConst;
import java.util.HashMap;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class l {
    public static String a = "1.0.0";
    public static String b = "";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static boolean f136c = false;
    public static boolean d = false;
    public static boolean e = false;
    public static boolean f = false;
    public static boolean g = true;
    public static boolean h = false;
    public static boolean i = false;
    public static boolean j = false;
    public static boolean k = false;
    public static volatile c l;
    public static final a m = new a();
    public static v2 n = v2.a;

    public static final String a(int i2) {
        String str;
        String str2;
        if (f136c) {
            StringBuilder sb = new StringBuilder();
            if (k) {
                str2 = "https://lstest.map.qq.com/nlpdr?sf";
            } else {
                str2 = d4.f + "?sf";
            }
            sb.append(str2);
            sb.append(i2);
            return sb.toString();
        }
        if (k) {
            str = "https://testdatalbs.sparta.html5.qq.com/tr?sf";
        } else {
            str = d4.d + "?sf";
        }
        if (i2 <= 1) {
            return i2 == 1 ? str : "";
        }
        return str + i2;
    }

    public static final String b() {
        return "fc4.";
    }

    public static final int a(String str) {
        if (str.startsWith("fc4") || str.startsWith("dc4")) {
            return 4;
        }
        if (str.startsWith("fc3") || str.startsWith("dc3")) {
            return 3;
        }
        if (str.startsWith("fc2") || str.startsWith("dc2")) {
            return 2;
        }
        return (str.startsWith("fc1") || str.startsWith("fc") || str.startsWith("dc")) ? 1 : -1;
    }

    public static HashMap<String, String> a() {
        HashMap<String, String> map = new HashMap<>();
        map.put("D_CH_ID", "fc_sdk");
        map.put("D_FC_SRC", "209");
        map.put("D_UP_INTERVAL", "1800000");
        map.put("D_UP_USE_HTTPS", AbsoluteConst.TRUE);
        map.put("D_MAX_1F_SIZE", "102400");
        map.put("D_NUM_UP", "1");
        map.put("D_MAX_BUF_WF", "25600");
        map.put("D_MAX_FOLDER_SIZE", "104857600");
        map.put("D_MAX_DAY_RENAME", "3");
        map.put("D_MAX_DAY_DELETE", "30");
        map.put("D_MAX_SIZE_UP_1DAY", "10485760");
        map.put("D_UP_NET", WXComponent.PROP_FS_WRAP_CONTENT);
        map.put("D_POS_COLL", AbsoluteConst.FALSE);
        map.put("D_WRITE_MAC", AbsoluteConst.FALSE);
        map.put("D_UP_WF_INFO", AbsoluteConst.TRUE);
        map.put("D_UP_U_TRACK_INFO", AbsoluteConst.FALSE);
        map.put("D_UP_GPS_FOR_NAVI", AbsoluteConst.FALSE);
        return map;
    }
}
