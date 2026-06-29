package io.dcloud.p036e.p037b;

import android.content.Intent;
import android.text.TextUtils;
import android.util.Log;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.ThreadPool;
import java.io.File;
import java.util.ArrayList;
import java.util.concurrent.ConcurrentHashMap;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.e.b.d */
/* JADX INFO: loaded from: classes2.dex */
class C2058d {

    /* JADX INFO: renamed from: a */
    AbsMgr f5321a;

    /* JADX INFO: renamed from: b */
    ConcurrentHashMap<String, c> f5322b = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: c */
    ArrayList<c> f5323c = new ArrayList<>();

    /* JADX INFO: renamed from: io.dcloud.e.b.d$a */
    class a implements MessageHandler.IMessages {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ c f5324a;

        /* JADX INFO: renamed from: io.dcloud.e.b.d$a$a, reason: collision with other inner class name */
        class C3468a implements ICallBack {
            C3468a() {
            }

            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int i, Object obj) {
                if (i == -1) {
                    Log.i("console", "nativeApp pull fail");
                } else if (i == 1) {
                    Log.i("console", "nativeApp pull success");
                }
                C2058d.this.f5322b.clear();
                C2058d.this.m5652a();
                return null;
            }
        }

        /* JADX INFO: renamed from: io.dcloud.e.b.d$a$b */
        class b implements Runnable {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ String f5327a;

            b(String str) {
                this.f5327a = str;
            }

            @Override // java.lang.Runnable
            public void run() {
                if (DHFile.delete(this.f5327a)) {
                    Log.i("console", "rm file success");
                } else {
                    Log.i("console", "rm file fail");
                }
                C2058d.this.f5322b.clear();
                C2058d.this.m5652a();
            }
        }

        a(c cVar) {
            this.f5324a = cVar;
        }

        @Override // io.dcloud.common.adapter.util.MessageHandler.IMessages
        public void execute(Object obj) {
            String str = this.f5324a.f5334a;
            str.hashCode();
            str.hashCode();
            switch (str) {
                case "delete":
                    String str2 = this.f5324a.f5335b;
                    if (!new File(str2).exists()) {
                        Log.i("console", "rm file fail");
                        C2058d.this.f5322b.clear();
                        C2058d.this.m5652a();
                        break;
                    } else {
                        ThreadPool.self().addSingleThreadTask(new b(str2));
                        break;
                    }
                    break;
                case "script":
                    String str3 = this.f5324a.f5335b;
                    if ("restart".equals(str3)) {
                        C2058d.this.f5321a.processEvent(IMgr.MgrType.AppMgr, 3, "snc:CID");
                    } else if (AbsoluteConst.JSON_KEY_DEBUG_REFRESH.equals(str3)) {
                        C2058d.this.f5321a.processEvent(IMgr.MgrType.AppMgr, 27, null);
                    } else if ("restartAndRun".equals(str3)) {
                        C2058d.this.f5321a.getContext().startActivity(Intent.makeRestartActivityTask(C2058d.this.f5321a.getContext().getPackageManager().getLaunchIntentForPackage(C2058d.this.f5321a.getContext().getPackageName()).getComponent()));
                        Runtime.getRuntime().exit(0);
                    }
                    C2058d.this.f5322b.clear();
                    C2058d.this.m5652a();
                    break;
                case "update":
                    String str4 = this.f5324a.f5335b;
                    if ("all".equals(str4)) {
                        C2058d.this.f5321a.processEvent(IMgr.MgrType.WindowMgr, 13, null);
                    } else if ("current".equals(str4)) {
                        C2058d.this.f5321a.processEvent(IMgr.MgrType.WindowMgr, 12, null);
                    } else {
                        C2058d.this.f5321a.processEvent(IMgr.MgrType.WindowMgr, 14, str4);
                    }
                    C2058d.this.f5322b.clear();
                    C2058d.this.m5652a();
                    break;
                case "pull":
                    String str5 = this.f5324a.f5335b;
                    if (!TextUtils.isEmpty(str5)) {
                        C2058d.this.m5655a(str5, new C3468a());
                        break;
                    }
                    break;
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.b.d$b */
    class b implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f5329a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f5330b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ File f5331c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ ICallBack f5332d;

        b(String str, String str2, File file, ICallBack iCallBack) {
            this.f5329a = str;
            this.f5330b = str2;
            this.f5331c = file;
            this.f5332d = iCallBack;
        }

        @Override // java.lang.Runnable
        public void run() {
            int iCopyFile = DHFile.copyFile(this.f5329a, this.f5330b);
            DHFile.delete(this.f5331c.getParent());
            if (iCopyFile == 1) {
                ICallBack iCallBack = this.f5332d;
                if (iCallBack != null) {
                    iCallBack.onCallBack(1, null);
                    return;
                }
                return;
            }
            ICallBack iCallBack2 = this.f5332d;
            if (iCallBack2 != null) {
                iCallBack2.onCallBack(-1, null);
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.b.d$c */
    class c {

        /* JADX INFO: renamed from: a */
        String f5334a;

        /* JADX INFO: renamed from: b */
        String f5335b;

        c() {
        }
    }

    C2058d(AbsMgr absMgr) {
        this.f5321a = null;
        this.f5321a = absMgr;
    }

    /* JADX INFO: renamed from: b */
    private ArrayList<c> m5651b(String str) {
        ArrayList<c> arrayList = new ArrayList<>(1);
        if (str.startsWith(AbsoluteConst.SOCKET_NATIVE_COMMAND)) {
            str = str.substring(4);
        }
        String strTrim = str.trim();
        int length = strTrim.length();
        ArrayList arrayList2 = new ArrayList();
        int i = 0;
        int i2 = 0;
        int i3 = 0;
        while (i2 < length) {
            char cCharAt = strTrim.charAt(i2);
            i2++;
            if (i2 == length || ((m5657b(cCharAt) && arrayList2.size() % 2 == 0) || m5656a(cCharAt))) {
                String strTrim2 = strTrim.substring(i3, i2).trim();
                if (!"".equals(strTrim2)) {
                    arrayList2.add(strTrim2);
                    i3 = i2;
                }
            }
        }
        int size = arrayList2.size();
        while (i < size) {
            c cVar = new c();
            cVar.f5334a = (String) arrayList2.get(i);
            cVar.f5335b = (String) arrayList2.get(i + 1);
            i += 2;
            arrayList.add(cVar);
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: a */
    synchronized void m5654a(String str) {
        ArrayList<c> arrayListM5651b = m5651b(str);
        if (arrayListM5651b != null && !arrayListM5651b.isEmpty()) {
            this.f5323c.addAll(arrayListM5651b);
        }
        m5652a();
    }

    /* JADX INFO: renamed from: a */
    boolean m5656a(char c2) {
        return c2 == '\r' || c2 == '\n';
    }

    /* JADX INFO: renamed from: b */
    boolean m5657b(char c2) {
        return c2 == '\t' || c2 == 11 || c2 == '\f' || c2 == ' ' || c2 == 160 || c2 == 12288;
    }

    /* JADX INFO: renamed from: a */
    public synchronized void m5652a() {
        ArrayList<c> arrayList;
        c cVarRemove;
        if (this.f5322b.isEmpty() && (arrayList = this.f5323c) != null && !arrayList.isEmpty() && (cVarRemove = this.f5323c.remove(0)) != null) {
            this.f5322b.put("runing", cVarRemove);
            m5653a(cVarRemove);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5653a(c cVar) {
        MessageHandler.sendMessage(new a(cVar), null);
    }

    /* JADX INFO: renamed from: a */
    public synchronized void m5655a(String str, ICallBack iCallBack) {
        JSONObject jSONObject;
        if (!PdrUtil.isEmpty(str)) {
            try {
                jSONObject = new JSONObject(str);
            } catch (JSONException e) {
                e.printStackTrace();
                jSONObject = null;
            }
            if (jSONObject == null) {
                Log.i("console", "nativeApp pull fail");
                if (iCallBack != null) {
                    iCallBack.onCallBack(-1, null);
                }
                return;
            }
            String strOptString = jSONObject.optString("appid");
            String strOptString2 = jSONObject.optString("filePath");
            if (!TextUtils.isEmpty(strOptString) && !TextUtils.isEmpty(strOptString2)) {
                String str2 = BaseInfo.sBaseFsAppsPath + strOptString + "/www";
                File file = new File(strOptString2);
                if (file.exists()) {
                    ThreadPool.self().addSingleThreadTask(new b(strOptString2, str2, file, iCallBack));
                } else {
                    Log.i("console", "nativeApp pull fail");
                    if (iCallBack != null) {
                        iCallBack.onCallBack(-1, null);
                    }
                }
            }
            Log.i("console", "nativeApp pull fail");
            if (iCallBack != null) {
                iCallBack.onCallBack(-1, null);
            }
        }
    }
}
