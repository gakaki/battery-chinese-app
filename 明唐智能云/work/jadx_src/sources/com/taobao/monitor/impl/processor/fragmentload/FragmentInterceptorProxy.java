package com.taobao.monitor.impl.processor.fragmentload;

import androidx.fragment.app.Fragment;

/* JADX INFO: loaded from: classes2.dex */
public class FragmentInterceptorProxy implements IFragmentInterceptor {
    public static final FragmentInterceptorProxy INSTANCE = new FragmentInterceptorProxy();
    private IFragmentInterceptor interceptor = null;

    @Override // com.taobao.monitor.impl.processor.fragmentload.IFragmentInterceptor
    public boolean needPopFragment(Fragment fragment) {
        IFragmentInterceptor iFragmentInterceptor = this.interceptor;
        if (iFragmentInterceptor != null) {
            return iFragmentInterceptor.needPopFragment(fragment);
        }
        return false;
    }

    public IFragmentInterceptor getInterceptor() {
        return this.interceptor;
    }

    public FragmentInterceptorProxy setInterceptor(IFragmentInterceptor iFragmentInterceptor) {
        this.interceptor = iFragmentInterceptor;
        return this;
    }
}
