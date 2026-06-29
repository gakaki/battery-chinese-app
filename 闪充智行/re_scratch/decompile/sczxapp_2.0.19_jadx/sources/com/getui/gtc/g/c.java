package com.getui.gtc.g;

import android.text.TextUtils;
import com.getui.gtc.api.SdkInfo;
import com.getui.gtc.base.GtcProvider;
import com.getui.gtc.base.util.ScheduleQueue;
import com.getui.gtc.e.c;
import com.getui.gtc.entity.a;
import com.getui.gtc.f.c;
import com.getui.gtc.f.e;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public final class c {
    String a;
    String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final Map<String, a.C0071a> f527c;

    public static class a {
        private static final c a = new c(0);
    }

    private c() {
        this.f527c = new HashMap();
        try {
            this.a = GtcProvider.context().getFilesDir().getAbsolutePath();
            File file = new File(this.a);
            if (!file.exists()) {
                file.mkdirs();
            }
            this.b = this.a + File.separator + "libs";
            File file2 = new File(this.b);
            if (!file2.exists()) {
                file2.mkdirs();
            }
            HashSet<String> hashSet = new HashSet(c.a.a.a.n);
            for (String str : hashSet) {
                if (a(str)) {
                    c.a.a.a.f(str);
                    com.getui.gtc.i.c.a.a("remove: ".concat(String.valueOf(hashSet)));
                }
            }
            com.getui.gtc.dyc.b.a.a(GtcProvider.context(), new e() { // from class: com.getui.gtc.g.c.1
                @Override // com.getui.gtc.f.e
                public final void a(String str2) {
                }

                @Override // com.getui.gtc.f.e
                public final void a(Map<String, String> map, Map<String, String> map2) {
                    if (map == null || map2 == null) {
                        return;
                    }
                    com.getui.gtc.entity.a aVarA = com.getui.gtc.entity.a.a(map2);
                    com.getui.gtc.entity.a aVarA2 = com.getui.gtc.entity.a.a(map);
                    if (aVarA2 != null) {
                        int size = aVarA2.a.size();
                        HashSet hashSet2 = new HashSet();
                        for (int i = 0; i < size; i++) {
                            a.C0071a c0071aA = aVarA2.a(i);
                            if (aVarA == null || aVarA.b(c0071aA.a) == null || !aVarA.b(c0071aA.a).b.equalsIgnoreCase(c0071aA.b) || !aVarA.b(c0071aA.a).f522c.equalsIgnoreCase(c0071aA.f522c)) {
                                hashSet2.add(c0071aA.f522c);
                            }
                        }
                        com.getui.gtc.i.c.a.a("wait remove: ".concat(String.valueOf(hashSet2)));
                        c.a.a.a.a(hashSet2);
                    }
                    if (aVarA != null) {
                        int size2 = aVarA.a.size();
                        for (int i2 = 0; i2 < size2; i2++) {
                            a.C0071a c0071aA2 = aVarA.a(i2);
                            if (!c.this.a(c0071aA2)) {
                                try {
                                    com.getui.gtc.h.b.a(c0071aA2, c.this.b + File.separator + c0071aA2.f522c);
                                } catch (Exception e) {
                                    com.getui.gtc.i.c.a.b(e);
                                }
                            }
                        }
                    }
                }
            }.f524c);
        } catch (Throwable th) {
            com.getui.gtc.i.c.a.c(th);
        }
    }

    /* synthetic */ c(byte b) {
        this();
    }

    private void b(SdkInfo sdkInfo) {
        List<a.C0071a> stubs = sdkInfo.getStubs();
        for (int i = 0; i < stubs.size(); i++) {
            final a.C0071a c0071a = stubs.get(i);
            if (!b(c0071a)) {
                this.f527c.put(c0071a.d, c0071a);
                if (c0071a.j) {
                    b.a(GtcProvider.context(), null, null, c0071a.d, sdkInfo.getAppid(), sdkInfo.getCid(), new com.getui.gtc.g.a.b() { // from class: com.getui.gtc.g.c.2
                        @Override // com.getui.gtc.g.a.b
                        public final void a(boolean z) {
                            if (z) {
                                return;
                            }
                            c.this.f527c.remove(c0071a.d);
                        }
                    });
                } else {
                    try {
                        b.a(GtcProvider.context(), c0071a.d, sdkInfo.getAppid(), sdkInfo.getCid());
                    } catch (Throwable th) {
                        this.f527c.remove(c0071a.d);
                        com.getui.gtc.i.c.a.b("local gtcFile failed: ".concat(String.valueOf(th)));
                    }
                }
            }
        }
    }

    private boolean b(a.C0071a c0071a) {
        return this.f527c.containsKey(c0071a.d);
    }

    private com.getui.gtc.entity.a c(final SdkInfo sdkInfo) {
        Map<String, String> mapA = com.getui.gtc.f.c.a(sdkInfo, new c.a() { // from class: com.getui.gtc.g.c.3
            @Override // com.getui.gtc.f.c.a
            public final void a(Map<String, String> map) {
                c.this.a(sdkInfo, com.getui.gtc.entity.a.a(map));
            }
        });
        if (mapA == null) {
            return null;
        }
        return com.getui.gtc.entity.a.a(mapA);
    }

    private static boolean c(a.C0071a c0071a) {
        if (!c0071a.d.endsWith(".gws.stub.PushExtension")) {
            return false;
        }
        try {
            Class.forName("com.igexin.sdk.PushManager");
            return false;
        } catch (Throwable th) {
            com.getui.gtc.i.c.a.a(th);
            return th instanceof ClassNotFoundException;
        }
    }

    final String a(SdkInfo sdkInfo, a.C0071a c0071a) {
        com.getui.gtc.entity.a aVarA;
        a.C0071a c0071aB;
        File file = new File(this.b + File.separator + c0071a.f522c);
        if (a(c0071a)) {
            return file.getAbsolutePath();
        }
        try {
            Map<String, String> mapA = com.getui.gtc.dyc.b.a.a(GtcProvider.context(), sdkInfo.getModuleName());
            if (mapA == null || (aVarA = com.getui.gtc.entity.a.a(mapA)) == null || (c0071aB = aVarA.b(c0071a.a)) == null || !c0071aB.e.equals(c0071a.e)) {
                return null;
            }
            com.getui.gtc.h.b.a(c0071a, file.getAbsolutePath());
            if (com.getui.gtc.i.b.a.a(file.getAbsolutePath()).equals(c0071a.e)) {
                return file.getAbsolutePath();
            }
            com.getui.gtc.i.b.a.a(file);
            throw new Exception("The net gtcFile save failed or has a wrong checksum");
        } catch (Exception e) {
            com.getui.gtc.i.c.a.b(e);
            return null;
        }
    }

    public final void a(SdkInfo sdkInfo) {
        b(sdkInfo);
        a(sdkInfo, c(sdkInfo));
    }

    final void a(SdkInfo sdkInfo, com.getui.gtc.entity.a aVar) {
        final SdkInfo sdkInfo2;
        if (aVar == null) {
            return;
        }
        ArrayList<Integer> arrayList = new ArrayList();
        int i = 0;
        while (i < aVar.a.size()) {
            final a.C0071a c0071aA = aVar.a(i);
            if (aVar.b || !c(c0071aA)) {
                if (!b(c0071aA)) {
                    final long jA = c.a.a.b.a(c0071aA.a);
                    if ((c0071aA.g <= 0 || jA <= 0 || System.currentTimeMillis() - jA <= c0071aA.g) && (jA <= 0 || !c0071aA.i)) {
                        this.f527c.put(c0071aA.d, c0071aA);
                        sdkInfo2 = sdkInfo;
                        ScheduleQueue.getInstance().addSchedule(new Runnable() { // from class: com.getui.gtc.g.c.4
                            @Override // java.lang.Runnable
                            public final void run() throws Throwable {
                                String strA = c.this.a(sdkInfo2, c0071aA);
                                if (strA == null) {
                                    c.this.f527c.remove(c0071aA.d);
                                    return;
                                }
                                File file = new File(strA);
                                final File file2 = new File(strA + com.getui.gtc.c.a.b);
                                com.getui.gtc.i.a.a.a(file, file2, c0071aA.f);
                                if (c0071aA.j) {
                                    b.a(GtcProvider.context(), file2.getAbsolutePath(), c.this.a, c0071aA.d, sdkInfo2.getAppid(), sdkInfo2.getCid(), new com.getui.gtc.g.a.b() { // from class: com.getui.gtc.g.c.4.1
                                        @Override // com.getui.gtc.g.a.b
                                        public final void a(boolean z) {
                                            com.getui.gtc.i.b.a.a(file2);
                                            if (!z) {
                                                c.this.f527c.remove(c0071aA.d);
                                            } else if (jA == 0) {
                                                c.a.a.b.a(c0071aA.a, System.currentTimeMillis());
                                            }
                                        }
                                    });
                                    return;
                                }
                                try {
                                    b.a(GtcProvider.context(), file2.getAbsolutePath(), c.this.a, c0071aA.d, sdkInfo2.getAppid(), sdkInfo2.getCid());
                                    if (jA == 0) {
                                        c.a.a.b.a(c0071aA.a, System.currentTimeMillis());
                                    }
                                } catch (Throwable th) {
                                    try {
                                        c.this.f527c.remove(c0071aA.d);
                                        com.getui.gtc.i.c.a.b("net gtcFile filed: ".concat(String.valueOf(th)));
                                    } finally {
                                        com.getui.gtc.i.b.a.a(file2);
                                    }
                                }
                            }
                        });
                    } else {
                        arrayList.add(Integer.valueOf(i));
                    }
                }
                i++;
                sdkInfo = sdkInfo2;
            } else {
                com.getui.gtc.i.c.a.a("no push, no gws");
            }
            sdkInfo2 = sdkInfo;
            i++;
            sdkInfo = sdkInfo2;
        }
        for (Integer num : arrayList) {
            a(aVar.a(num.intValue()).f522c);
            aVar.c(num.intValue());
        }
    }

    final boolean a(a.C0071a c0071a) {
        File file = new File(this.b + File.separator + c0071a.f522c);
        if (file.exists() && file.isFile()) {
            return com.getui.gtc.i.b.a.a(file.getAbsolutePath()).equals(c0071a.e);
        }
        return false;
    }

    public final boolean a(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        try {
            com.getui.gtc.i.b.a.a(this.a, str);
            String strA = com.getui.gtc.g.a.a(str);
            if (TextUtils.isEmpty(strA)) {
                return true;
            }
            com.getui.gtc.i.b.a.a(new File(this.a + "/" + strA));
            return true;
        } catch (Exception e) {
            com.getui.gtc.i.c.a.c(e);
            return false;
        }
    }
}
