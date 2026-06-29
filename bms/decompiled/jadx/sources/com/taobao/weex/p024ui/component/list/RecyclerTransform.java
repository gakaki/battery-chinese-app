package com.taobao.weex.p024ui.component.list;

import androidx.recyclerview.widget.RecyclerView;
import com.taobao.weex.p024ui.view.listview.adapter.TransformItemDecoration;
import com.taobao.weex.utils.WXLogUtils;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes2.dex */
public class RecyclerTransform {
    private static final String TAG = "RecyclerTransform";
    public static final String TRANSFORM = "transform";
    private static final Pattern transformPattern = Pattern.compile("([a-z]+)\\(([0-9\\.]+),?([0-9\\.]+)?\\)");

    /* JADX WARN: Removed duplicated region for block: B:31:0x0069  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x00a9 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:60:0x006c A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static RecyclerView.ItemDecoration parseTransforms(int i, String str) {
        byte b;
        if (str == null) {
            return null;
        }
        Matcher matcher = transformPattern.matcher(str);
        float f = 0.0f;
        int i2 = 0;
        int i3 = 0;
        int i4 = 0;
        float f2 = 0.0f;
        float f3 = 0.0f;
        while (matcher.find()) {
            String strGroup = matcher.group();
            String strGroup2 = matcher.group(1);
            try {
                int iHashCode = strGroup2.hashCode();
                if (iHashCode == -1267206133) {
                    if (strGroup2.equals("opacity")) {
                        b = 2;
                    }
                    if (b != 0) {
                    }
                } else if (iHashCode == -925180581) {
                    if (strGroup2.equals("rotate")) {
                        b = 3;
                    }
                    if (b != 0) {
                    }
                } else if (iHashCode != 109250890) {
                    b = (iHashCode == 1052832078 && strGroup2.equals("translate")) ? (byte) 1 : (byte) -1;
                    if (b != 0) {
                        f2 = Float.parseFloat(matcher.group(2));
                        f3 = Float.parseFloat(matcher.group(3));
                    } else if (b == 1) {
                        i2 = Integer.parseInt(matcher.group(2));
                        i3 = Integer.parseInt(matcher.group(3));
                    } else if (b == 2) {
                        f = Float.parseFloat(matcher.group(2));
                    } else if (b != 3) {
                        WXLogUtils.m5038e(TAG, "Invaild transform expression:" + strGroup);
                    } else {
                        i4 = Integer.parseInt(matcher.group(2));
                    }
                } else {
                    if (strGroup2.equals("scale")) {
                        b = 0;
                    }
                    if (b != 0) {
                    }
                }
            } catch (NumberFormatException e) {
                WXLogUtils.m5039e("", e);
                WXLogUtils.m5038e(TAG, "Invaild transform expression:" + strGroup);
            }
        }
        return new TransformItemDecoration(i == 1, f, i2, i3, i4, f2, f3);
    }
}
