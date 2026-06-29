package com.xiaomi.push;

import android.content.Context;
import android.text.TextUtils;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class hf {
    private static HashMap<String, ArrayList<hn>> a(Context context, List<hn> list) {
        if (list == null || list.size() == 0) {
            return null;
        }
        HashMap<String, ArrayList<hn>> map = new HashMap<>();
        for (hn hnVar : list) {
            a(context, hnVar);
            ArrayList<hn> arrayList = map.get(hnVar.c());
            if (arrayList == null) {
                arrayList = new ArrayList<>();
                map.put(hnVar.c(), arrayList);
            }
            arrayList.add(hnVar);
        }
        return map;
    }

    private static void a(Context context, hh hhVar, HashMap<String, ArrayList<hn>> map) {
        for (Map.Entry<String, ArrayList<hn>> entry : map.entrySet()) {
            try {
                ArrayList<hn> value = entry.getValue();
                if (value != null && value.size() != 0) {
                    hhVar.a(value, value.get(0).e(), entry.getKey());
                }
            } catch (Exception unused) {
            }
        }
    }

    public static void a(Context context, hh hhVar, List<hn> list) {
        HashMap<String, ArrayList<hn>> mapA = a(context, list);
        if (mapA != null && mapA.size() != 0) {
            a(context, hhVar, mapA);
            return;
        }
        com.xiaomi.channel.commonutils.logger.b.m235a("TinyData TinyDataCacheUploader.uploadTinyData itemsUploading == null || itemsUploading.size() == 0  ts:" + System.currentTimeMillis());
    }

    private static void a(Context context, hn hnVar) {
        if (hnVar.f941a) {
            hnVar.a("push_sdk_channel");
        }
        if (TextUtils.isEmpty(hnVar.d())) {
            hnVar.f(com.xiaomi.push.service.bz.a());
        }
        hnVar.b(System.currentTimeMillis());
        if (TextUtils.isEmpty(hnVar.e())) {
            hnVar.e(context.getPackageName());
        }
        if (TextUtils.isEmpty(hnVar.c())) {
            hnVar.e(hnVar.e());
        }
    }
}
