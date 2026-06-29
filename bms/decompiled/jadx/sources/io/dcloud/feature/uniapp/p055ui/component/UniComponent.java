package io.dcloud.feature.uniapp.p055ui.component;

import android.view.View;
import com.taobao.weex.WXSDKManager;
import com.taobao.weex.p024ui.IFComponentHolder;
import com.taobao.weex.p024ui.action.BasicComponentData;
import com.taobao.weex.p024ui.component.WXComponent;
import com.taobao.weex.p024ui.component.WXVContainer;
import io.dcloud.feature.uniapp.UniSDKInstance;
import io.dcloud.feature.uniapp.p055ui.AbsAnimationHolder;
import io.dcloud.feature.uniapp.p055ui.AbsIComponentHolder;
import io.dcloud.feature.uniapp.p055ui.action.AbsComponentData;

/* JADX INFO: loaded from: classes2.dex */
public class UniComponent<T extends View> extends WXComponent<T> {
    public UniSDKInstance mUniSDKInstance;

    public interface OnClickListener extends WXComponent.OnClickListener {
    }

    public interface OnFocusChangeListener extends WXComponent.OnFocusChangeListener {
    }

    public UniComponent(UniSDKInstance uniSDKInstance, AbsVContainer absVContainer, int i, AbsComponentData absComponentData) {
        super(uniSDKInstance, (WXVContainer) absVContainer, i, (BasicComponentData) absComponentData);
        this.mUniSDKInstance = uniSDKInstance;
    }

    public UniComponent(UniSDKInstance uniSDKInstance, AbsVContainer absVContainer, AbsComponentData absComponentData) {
        super(uniSDKInstance, (WXVContainer) absVContainer, (BasicComponentData) absComponentData);
        this.mUniSDKInstance = uniSDKInstance;
    }

    protected final void addClickListener(OnClickListener onClickListener) {
        super.addClickListener((WXComponent.OnClickListener) onClickListener);
    }

    protected final void addFocusChangeListener(OnFocusChangeListener onFocusChangeListener) {
        super.addFocusChangeListener((WXComponent.OnFocusChangeListener) onFocusChangeListener);
    }

    @Override // com.taobao.weex.p024ui.component.WXComponent
    public final void bindData(WXComponent wXComponent) {
        super.bindData(wXComponent);
    }

    @Override // com.taobao.weex.p024ui.component.WXComponent
    public final void bindHolder(IFComponentHolder iFComponentHolder) {
        super.bindHolder(iFComponentHolder);
    }

    public void bindHolder(AbsIComponentHolder absIComponentHolder) {
        super.bindHolder((IFComponentHolder) absIComponentHolder);
    }

    @Override // com.taobao.weex.p024ui.component.WXComponent
    public void destroy() {
        super.destroy();
        this.mUniSDKInstance = null;
    }

    public final AbsBasicComponent findUniComponent(String str) {
        if (getInstance() == null || str == null) {
            return null;
        }
        return WXSDKManager.getInstance().getWXRenderManager().getWXComponent(getInstanceId(), str);
    }

    public UniSDKInstance getUniInstance() {
        return this.mUniSDKInstance;
    }

    public void postAnimation(UniAnimationHolder uniAnimationHolder) {
        super.postAnimation((AbsAnimationHolder) uniAnimationHolder);
    }

    @Override // com.taobao.weex.p024ui.component.WXComponent
    public final void updateStyles(WXComponent wXComponent) {
        super.updateStyles(wXComponent);
    }

    protected void updateStyles(UniComponent uniComponent) {
        updateStyles(uniComponent);
    }
}
