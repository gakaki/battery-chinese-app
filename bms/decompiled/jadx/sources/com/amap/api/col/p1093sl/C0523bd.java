package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.maps.offlinemap.OfflineMapCity;
import com.amap.api.maps.offlinemap.OfflineMapProvince;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bd */
/* JADX INFO: compiled from: OfflineMapDownloadList.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0523bd {

    /* JADX INFO: renamed from: a */
    public ArrayList<OfflineMapProvince> f410a = new ArrayList<>();

    /* JADX INFO: renamed from: b */
    private C0534bo f411b;

    /* JADX INFO: renamed from: c */
    private Context f412c;

    /* JADX INFO: renamed from: a */
    private static boolean m1081a(int i) {
        return i == 4;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m1082a(int i, int i2) {
        return i2 != 1 || i <= 2 || i >= 98;
    }

    /* JADX INFO: renamed from: b */
    private static boolean m1086b(int i) {
        return i == 0 || i == 2 || i == 3 || i == 1 || i == 102 || i == 101 || i == 103 || i == -1;
    }

    public C0523bd(Context context) {
        this.f412c = context;
        this.f411b = C0534bo.m1143a(context);
    }

    /* JADX INFO: renamed from: a */
    private void m1078a(C0529bj c0529bj) {
        C0534bo c0534bo = this.f411b;
        if (c0534bo == null || c0529bj == null) {
            return;
        }
        c0534bo.m1151a(c0529bj);
    }

    /* JADX INFO: renamed from: b */
    private void m1085b(C0529bj c0529bj) {
        C0534bo c0534bo = this.f411b;
        if (c0534bo != null) {
            c0534bo.m1154b(c0529bj);
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m1083a(OfflineMapProvince offlineMapProvince) {
        if (offlineMapProvince == null) {
            return false;
        }
        Iterator<OfflineMapCity> it = offlineMapProvince.getCityList().iterator();
        while (it.hasNext()) {
            if (it.next().getState() != 4) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: a */
    public final ArrayList<OfflineMapProvince> m1089a() {
        ArrayList<OfflineMapProvince> arrayList = new ArrayList<>();
        synchronized (this.f410a) {
            Iterator<OfflineMapProvince> it = this.f410a.iterator();
            while (it.hasNext()) {
                arrayList.add(it.next());
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: a */
    public final OfflineMapCity m1088a(String str) {
        if (str == null || "".equals(str)) {
            return null;
        }
        synchronized (this.f410a) {
            Iterator<OfflineMapProvince> it = this.f410a.iterator();
            while (it.hasNext()) {
                for (OfflineMapCity offlineMapCity : it.next().getCityList()) {
                    if (offlineMapCity.getCode().equals(str)) {
                        return offlineMapCity;
                    }
                }
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    public final OfflineMapCity m1092b(String str) {
        if (str == null || "".equals(str)) {
            return null;
        }
        synchronized (this.f410a) {
            Iterator<OfflineMapProvince> it = this.f410a.iterator();
            while (it.hasNext()) {
                for (OfflineMapCity offlineMapCity : it.next().getCityList()) {
                    if (offlineMapCity.getCity().trim().equalsIgnoreCase(str.trim())) {
                        return offlineMapCity;
                    }
                }
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: c */
    public final OfflineMapProvince m1094c(String str) {
        if (str == null || "".equals(str)) {
            return null;
        }
        synchronized (this.f410a) {
            for (OfflineMapProvince offlineMapProvince : this.f410a) {
                if (offlineMapProvince.getProvinceName().trim().equalsIgnoreCase(str.trim())) {
                    return offlineMapProvince;
                }
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    public final ArrayList<OfflineMapCity> m1093b() {
        ArrayList<OfflineMapCity> arrayList = new ArrayList<>();
        synchronized (this.f410a) {
            Iterator<OfflineMapProvince> it = this.f410a.iterator();
            while (it.hasNext()) {
                Iterator<OfflineMapCity> it2 = it.next().getCityList().iterator();
                while (it2.hasNext()) {
                    arrayList.add(it2.next());
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: a */
    public final void m1091a(List<OfflineMapProvince> list) {
        OfflineMapProvince next;
        OfflineMapCity next2;
        synchronized (this.f410a) {
            if (this.f410a.size() > 0) {
                for (int i = 0; i < this.f410a.size(); i++) {
                    OfflineMapProvince offlineMapProvince = this.f410a.get(i);
                    Iterator<OfflineMapProvince> it = list.iterator();
                    while (true) {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                        if (offlineMapProvince.getPinyin().equals(next.getPinyin())) {
                            break;
                        }
                        if (offlineMapProvince.getPinyin().equals("quanguogaiyaotu") || offlineMapProvince.getProvinceCode().equals("000001") || offlineMapProvince.getProvinceCode().equals("100000")) {
                            if (next.getPinyin().equals("quanguogaiyaotu")) {
                                break;
                            }
                        }
                    }
                    if (next != null) {
                        m1080a(offlineMapProvince, next);
                        ArrayList<OfflineMapCity> cityList = offlineMapProvince.getCityList();
                        ArrayList<OfflineMapCity> cityList2 = next.getCityList();
                        for (int i2 = 0; i2 < cityList.size(); i2++) {
                            OfflineMapCity offlineMapCity = cityList.get(i2);
                            Iterator<OfflineMapCity> it2 = cityList2.iterator();
                            while (true) {
                                if (it2.hasNext()) {
                                    next2 = it2.next();
                                    if (offlineMapCity.getPinyin().equals(next2.getPinyin())) {
                                        break;
                                    }
                                } else {
                                    next2 = null;
                                    break;
                                }
                            }
                            if (next2 != null) {
                                m1079a(offlineMapCity, next2);
                            }
                        }
                    }
                }
            } else {
                Iterator<OfflineMapProvince> it3 = list.iterator();
                while (it3.hasNext()) {
                    this.f410a.add(it3.next());
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1079a(OfflineMapCity offlineMapCity, OfflineMapCity offlineMapCity2) {
        offlineMapCity.setUrl(offlineMapCity2.getUrl());
        offlineMapCity.setVersion(offlineMapCity2.getVersion());
        offlineMapCity.setSize(offlineMapCity2.getSize());
        offlineMapCity.setCode(offlineMapCity2.getCode());
        offlineMapCity.setPinyin(offlineMapCity2.getPinyin());
        offlineMapCity.setJianpin(offlineMapCity2.getJianpin());
    }

    /* JADX INFO: renamed from: a */
    private static void m1080a(OfflineMapProvince offlineMapProvince, OfflineMapProvince offlineMapProvince2) {
        offlineMapProvince.setUrl(offlineMapProvince2.getUrl());
        offlineMapProvince.setVersion(offlineMapProvince2.getVersion());
        offlineMapProvince.setSize(offlineMapProvince2.getSize());
        offlineMapProvince.setPinyin(offlineMapProvince2.getPinyin());
        offlineMapProvince.setJianpin(offlineMapProvince2.getJianpin());
    }

    /* JADX INFO: renamed from: c */
    public final ArrayList<OfflineMapCity> m1095c() {
        ArrayList<OfflineMapCity> arrayList;
        synchronized (this.f410a) {
            arrayList = new ArrayList<>();
            for (OfflineMapProvince offlineMapProvince : this.f410a) {
                if (offlineMapProvince != null) {
                    for (OfflineMapCity offlineMapCity : offlineMapProvince.getCityList()) {
                        if (offlineMapCity.getState() == 4 || offlineMapCity.getState() == 7) {
                            arrayList.add(offlineMapCity);
                        }
                    }
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: d */
    public final ArrayList<OfflineMapProvince> m1096d() {
        ArrayList<OfflineMapProvince> arrayList;
        synchronized (this.f410a) {
            arrayList = new ArrayList<>();
            for (OfflineMapProvince offlineMapProvince : this.f410a) {
                if (offlineMapProvince != null && (offlineMapProvince.getState() == 4 || offlineMapProvince.getState() == 7)) {
                    arrayList.add(offlineMapProvince);
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: e */
    public final ArrayList<OfflineMapCity> m1097e() {
        ArrayList<OfflineMapCity> arrayList;
        synchronized (this.f410a) {
            arrayList = new ArrayList<>();
            for (OfflineMapProvince offlineMapProvince : this.f410a) {
                if (offlineMapProvince != null) {
                    for (OfflineMapCity offlineMapCity : offlineMapProvince.getCityList()) {
                        if (m1086b(offlineMapCity.getState())) {
                            arrayList.add(offlineMapCity);
                        }
                    }
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: f */
    public final ArrayList<OfflineMapProvince> m1098f() {
        ArrayList<OfflineMapProvince> arrayList;
        synchronized (this.f410a) {
            arrayList = new ArrayList<>();
            for (OfflineMapProvince offlineMapProvince : this.f410a) {
                if (offlineMapProvince != null && m1086b(offlineMapProvince.getState())) {
                    arrayList.add(offlineMapProvince);
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: a */
    public final void m1090a(C0517ay c0517ay) {
        String pinyin = c0517ay.getPinyin();
        synchronized (this.f410a) {
            Iterator<OfflineMapProvince> it = this.f410a.iterator();
            loop0: while (true) {
                if (!it.hasNext()) {
                    break;
                }
                OfflineMapProvince next = it.next();
                if (next != null) {
                    for (OfflineMapCity offlineMapCity : next.getCityList()) {
                        if (offlineMapCity.getPinyin().trim().equals(pinyin.trim())) {
                            m1076a(c0517ay, offlineMapCity);
                            m1077a(c0517ay, next);
                            break loop0;
                        }
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m1076a(C0517ay c0517ay, OfflineMapCity offlineMapCity) {
        int iM1222b = c0517ay.m983c().m1222b();
        if (c0517ay.m983c().equals(c0517ay.f358a)) {
            m1085b(c0517ay.m1000t());
        } else {
            if (c0517ay.m983c().equals(c0517ay.f363f)) {
                c0517ay.getCity();
                m1084b(c0517ay);
                c0517ay.m1000t().m1123b();
            }
            if (m1082a(c0517ay.getcompleteCode(), c0517ay.m983c().m1222b())) {
                m1078a(c0517ay.m1000t());
            }
        }
        offlineMapCity.setState(iM1222b);
        offlineMapCity.setCompleteCode(c0517ay.getcompleteCode());
    }

    /* JADX INFO: renamed from: b */
    private void m1084b(C0517ay c0517ay) {
        File[] fileArrListFiles = new File(C0598dy.m1568c(this.f412c)).listFiles();
        if (fileArrListFiles == null) {
            return;
        }
        for (File file : fileArrListFiles) {
            if (file.isFile() && file.exists() && file.getName().contains(c0517ay.getAdcode()) && file.getName().endsWith(".zip.tmp.dt")) {
                file.delete();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m1077a(C0517ay c0517ay, OfflineMapProvince offlineMapProvince) {
        C0529bj c0529bj;
        int iM1222b = c0517ay.m983c().m1222b();
        if (iM1222b == 6) {
            offlineMapProvince.setState(iM1222b);
            offlineMapProvince.setCompleteCode(0);
            m1085b(new C0529bj(offlineMapProvince, this.f412c));
            try {
                C0542bw.m1204b(offlineMapProvince.getProvinceCode(), this.f412c);
                return;
            } catch (IOException e) {
                e.printStackTrace();
                return;
            } catch (Exception e2) {
                e2.printStackTrace();
                return;
            }
        }
        if (m1081a(iM1222b) && m1083a(offlineMapProvince)) {
            if (c0517ay.getPinyin().equals(offlineMapProvince.getPinyin())) {
                offlineMapProvince.setState(iM1222b);
                offlineMapProvince.setCompleteCode(c0517ay.getcompleteCode());
                offlineMapProvince.setVersion(c0517ay.getVersion());
                offlineMapProvince.setUrl(c0517ay.getUrl());
                c0529bj = new C0529bj(offlineMapProvince, this.f412c);
                c0529bj.m1122a(c0517ay.m973a());
                c0529bj.m1133d(c0517ay.getCode());
            } else {
                offlineMapProvince.setState(iM1222b);
                offlineMapProvince.setCompleteCode(100);
                c0529bj = new C0529bj(offlineMapProvince, this.f412c);
            }
            c0529bj.m1123b();
            m1078a(c0529bj);
            c0529bj.m1130c();
        }
    }

    /* JADX INFO: renamed from: g */
    public final void m1099g() {
        m1087h();
        this.f411b = null;
        this.f412c = null;
    }

    /* JADX INFO: renamed from: h */
    private void m1087h() {
        ArrayList<OfflineMapProvince> arrayList = this.f410a;
        if (arrayList != null) {
            synchronized (arrayList) {
                this.f410a.clear();
            }
        }
    }
}
