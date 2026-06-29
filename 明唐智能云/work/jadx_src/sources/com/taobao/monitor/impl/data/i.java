package com.taobao.monitor.impl.data;

import android.view.View;
import anet.channel.strategy.dispatch.DispatchConstants;
import com.taobao.monitor.impl.common.Global;
import com.taobao.monitor.impl.logger.Logger;
import java.lang.ref.WeakReference;

/* JADX INFO: compiled from: PageLoadCalculate.java */
/* JADX INFO: loaded from: classes2.dex */
public class i implements f, Runnable {
    private a a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final WeakReference<View> f366a;
    private volatile boolean i = false;

    /* JADX INFO: compiled from: PageLoadCalculate.java */
    public interface a {
        void a(float f);
    }

    public i(View view) {
        this.f366a = new WeakReference<>(view);
    }

    public i a(a aVar) {
        this.a = aVar;
        return this;
    }

    @Override // com.taobao.monitor.impl.data.f
    public void execute() {
        Global.instance().getAsyncUiHandler().postDelayed(this, 50L);
    }

    @Override // com.taobao.monitor.impl.data.f
    public void stop() {
        this.i = true;
        Global.instance().getAsyncUiHandler().removeCallbacks(this);
        Global.instance().handler().post(new Runnable() { // from class: com.taobao.monitor.impl.data.i.1
            @Override // java.lang.Runnable
            public void run() {
                i.this.a = null;
            }
        });
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.i) {
            return;
        }
        g();
        Global.instance().getAsyncUiHandler().postDelayed(this, 75L);
    }

    private void g() {
        View view = this.f366a.get();
        if (view == null) {
            stop();
            Logger.d("PageLoadCalculate", "check root view null, stop");
            return;
        }
        try {
            View viewFindViewById = view.findViewById(view.getResources().getIdentifier("content", "id", DispatchConstants.ANDROID));
            if (viewFindViewById == null) {
                viewFindViewById = view;
            }
            if (viewFindViewById.getHeight() * viewFindViewById.getWidth() == 0) {
                Logger.d("PageLoadCalculate", "check not draw");
            } else {
                a(viewFindViewById, view);
            }
        } catch (NullPointerException e) {
            Logger.w("PageLoadCalculate", "check exception: " + e.getMessage());
        }
    }

    private void a(View view, View view2) {
        if (this.a != null) {
            float fA = new b(view, view2).a();
            Logger.d("PageLoadCalculate", "calculateDraw percent: " + fA);
            this.a.a(fA);
        }
    }
}
