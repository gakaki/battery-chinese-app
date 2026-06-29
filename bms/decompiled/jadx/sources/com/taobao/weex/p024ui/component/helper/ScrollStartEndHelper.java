package com.taobao.weex.p024ui.component.helper;

import android.os.Handler;
import android.os.Looper;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p024ui.component.DCWXScroller;
import com.taobao.weex.p024ui.component.WXBaseScroller;
import com.taobao.weex.p024ui.component.WXComponent;
import com.taobao.weex.p024ui.component.list.BasicListComponent;
import com.taobao.weex.p024ui.component.list.ListComponentView;
import com.taobao.weex.p024ui.component.list.template.WXRecyclerTemplateList;
import com.taobao.weex.p024ui.view.refresh.wrapper.BounceRecyclerView;
import com.taobao.weex.utils.WXUtils;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class ScrollStartEndHelper implements Runnable {
    private WXComponent component;
    private boolean hasScrollEnd;
    private boolean hasStart;
    private long minInterval;

    /* JADX INFO: renamed from: x */
    private int f4662x;

    /* JADX INFO: renamed from: y */
    private int f4663y;
    private boolean canStart = false;
    private int oldState = 0;
    private Handler handler = new Handler(Looper.getMainLooper());

    public ScrollStartEndHelper(WXComponent wXComponent) {
        this.component = wXComponent;
        this.minInterval = WXUtils.getNumberInt(wXComponent.getAttrs().get("minscrolldelayinterval"), 32);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private Map<String, Object> getScrollEvent(int i, int i2) {
        ListComponentView listComponentView;
        WXComponent wXComponent = this.component;
        if (wXComponent instanceof BasicListComponent) {
            BasicListComponent basicListComponent = (BasicListComponent) wXComponent;
            if (!(basicListComponent.getHostView() instanceof ListComponentView) || (listComponentView = (ListComponentView) basicListComponent.getHostView()) == null) {
                return null;
            }
            return basicListComponent.getScrollEvent(listComponentView.getInnerView(), i, i2);
        }
        if (wXComponent instanceof WXRecyclerTemplateList) {
            WXRecyclerTemplateList wXRecyclerTemplateList = (WXRecyclerTemplateList) wXComponent;
            return wXRecyclerTemplateList.getScrollEvent(((BounceRecyclerView) wXRecyclerTemplateList.getHostView()).getInnerView(), i, i2);
        }
        if (wXComponent instanceof DCWXScroller) {
            return ((DCWXScroller) wXComponent).getScrollEvent(i, i2);
        }
        if (wXComponent instanceof WXBaseScroller) {
            return ((WXBaseScroller) wXComponent).getScrollEvent(i, i2);
        }
        return null;
    }

    public static boolean isScrollEvent(String str) {
        return "scroll".equals(str) || Constants.Event.SCROLL_START.equals(str) || Constants.Event.SCROLL_END.equals(str);
    }

    public void onScrollStateChanged(int i) {
        if (this.oldState == 0) {
            this.canStart = true;
        }
        if (i == 0) {
            this.hasScrollEnd = true;
            this.handler.removeCallbacks(this);
            this.handler.postDelayed(this, this.minInterval);
        }
        this.oldState = i;
    }

    public void onScrolled(int i, int i2) {
        Map<String, Object> scrollEvent;
        if (this.component.getEvents().contains(Constants.Event.SCROLL_START) || this.component.getEvents().contains(Constants.Event.SCROLL_END)) {
            this.f4662x = i;
            this.f4663y = i2;
            if (!this.hasStart && this.canStart) {
                if (this.component.getEvents().contains(Constants.Event.SCROLL_START) && (scrollEvent = getScrollEvent(i, i2)) != null && !scrollEvent.isEmpty()) {
                    this.component.fireEvent(Constants.Event.SCROLL_START, scrollEvent);
                }
                this.hasStart = true;
                this.canStart = false;
            }
            this.handler.removeCallbacks(this);
            this.handler.postDelayed(this, this.minInterval);
        }
    }

    @Override // java.lang.Runnable
    public void run() {
        if (!this.component.isDestoryed() && this.hasScrollEnd) {
            if (this.canStart) {
                this.component.fireEvent(Constants.Event.SCROLL_START, getScrollEvent(this.f4662x, this.f4663y));
                this.canStart = false;
            }
            if (this.component.getEvents().contains(Constants.Event.SCROLL_END)) {
                this.component.fireEvent(Constants.Event.SCROLL_END, getScrollEvent(this.f4662x, this.f4663y));
            }
            this.hasStart = false;
            this.hasScrollEnd = false;
        }
    }
}
