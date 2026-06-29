package io.dcloud.common.core.p031ui;

import android.text.TextUtils;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IJsInterface;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.IReflectAble;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.TestUtil;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONException;

/* JADX INFO: renamed from: io.dcloud.common.core.ui.h */
/* JADX INFO: loaded from: classes2.dex */
class C1979h implements IJsInterface, IReflectAble {

    /* JADX INFO: renamed from: a */
    static boolean f5038a = false;

    /* JADX INFO: renamed from: b */
    static final Class[] f5039b = {String.class, String.class};

    /* JADX INFO: renamed from: c */
    AbsMgr f5040c;

    /* JADX INFO: renamed from: d */
    IWebview f5041d;

    /* JADX INFO: renamed from: e */
    String f5042e;

    /* JADX INFO: renamed from: f */
    MessageHandler.IMessages f5043f = new a();

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.h$a */
    class a implements MessageHandler.IMessages {
        a() {
        }

        @Override // io.dcloud.common.adapter.util.MessageHandler.IMessages
        public void execute(Object obj) {
            Object[] objArr = (Object[]) obj;
            C1979h.this.exec(String.valueOf(objArr[0]), String.valueOf(objArr[1]), (JSONArray) objArr[2]);
        }
    }

    C1979h(IWebview iWebview) {
        this.f5040c = null;
        this.f5041d = null;
        this.f5042e = null;
        this.f5041d = iWebview;
        this.f5042e = iWebview.obtainFrameView().obtainApp().obtainAppId();
        this.f5040c = this.f5041d.obtainFrameView().obtainWindowMgr();
    }

    @Override // io.dcloud.common.DHInterface.IJsInterface
    public String exec(String str, String str2, String str3) {
        return exec(str, str2, JSONUtil.createJSONArray(str3));
    }

    @Override // io.dcloud.common.DHInterface.IJsInterface
    public void forceStop(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.f5040c.processEvent(IMgr.MgrType.WindowMgr, 20, str);
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // io.dcloud.common.DHInterface.IJsInterface
    public String exec(String str, String str2, JSONArray jSONArray) {
        if (this.f5041d.getContext() == null) {
            return "";
        }
        try {
            String lowerCase = str.toLowerCase(Locale.ENGLISH);
            "io.dcloud.HBuilder".equals(this.f5041d.getContext().getPackageName());
            return String.valueOf(this.f5040c.processEvent(IMgr.MgrType.FeatureMgr, 1, new Object[]{this.f5041d, lowerCase, str2, jSONArray}));
        } catch (Exception e) {
            Logger.m5254w("JsInterfaceImpl.exec pApiFeatureName=" + str + ";pActionName=" + str2 + ";pArgs=" + String.valueOf(jSONArray), e);
            return null;
        }
    }

    @Override // io.dcloud.common.DHInterface.IJsInterface
    public String prompt(String str, String str2) {
        if (!f5038a) {
            TestUtil.record("JsInterfaceImpl", Thread.currentThread());
            f5038a = true;
        }
        if (str2 != null && str2.length() > 3 && str2.substring(0, 4).equals("pdr:")) {
            try {
                JSONArray jSONArray = new JSONArray(str2.substring(4));
                String string = jSONArray.getString(0);
                String string2 = jSONArray.getString(1);
                boolean z = jSONArray.getBoolean(2);
                JSONArray jSONArrayCreateJSONArray = JSONUtil.createJSONArray(str);
                if (!z) {
                    return exec(string, string2, jSONArrayCreateJSONArray);
                }
                MessageHandler.sendMessage(this.f5043f, new Object[]{string, string2, jSONArrayCreateJSONArray});
            } catch (JSONException e) {
                e.printStackTrace();
            }
        }
        return null;
    }
}
