package com.scwang.smartrefresh.layout.impl;

import android.animation.ValueAnimator;
import android.content.Context;
import android.database.DataSetObserver;
import android.os.Build;
import android.util.SparseArray;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebView;
import android.widget.AbsListView;
import android.widget.FrameLayout;
import android.widget.ListView;
import android.widget.ScrollView;
import androidx.constraintlayout.solver.widgets.analyzer.BasicMeasure;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.view.NestedScrollingChild;
import androidx.core.view.NestedScrollingParent;
import androidx.core.view.ScrollingView;
import androidx.core.widget.NestedScrollView;
import androidx.fragment.app.Fragment;
import androidx.legacy.widget.Space;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.PagerAdapterWrapper;
import androidx.viewpager.widget.ViewPager;
import com.google.android.material.appbar.AppBarLayout;
import com.scwang.smartrefresh.layout.api.RefreshContent;
import com.scwang.smartrefresh.layout.api.RefreshKernel;
import com.scwang.smartrefresh.layout.api.RefreshLayout;
import com.scwang.smartrefresh.layout.api.ScrollBoundaryDecider;
import com.scwang.smartrefresh.layout.constant.RefreshState;
import com.scwang.smartrefresh.layout.util.ScrollBoundaryUtil;
import java.lang.reflect.Field;
import java.util.Collections;
import java.util.concurrent.LinkedBlockingQueue;

/* JADX INFO: loaded from: classes2.dex */
public class RefreshContentWrapper implements RefreshContent {
    protected static final String TAG_REFRESH_CONTENT_WRAPPER = "TAG_REFRESH_CONTENT_WRAPPER";
    protected View mContentView;
    protected View mFixedFooter;
    protected View mFixedHeader;
    protected MotionEvent mMotionEvent;
    protected View mRealContentView;
    protected View mScrollableView;
    protected int mHeaderHeight = Integer.MAX_VALUE;
    protected int mFooterHeight = Integer.MAX_VALUE - 1;
    protected boolean mEnableRefresh = true;
    protected boolean mEnableLoadmore = true;
    protected ScrollBoundaryDeciderAdapter mBoundaryAdapter = new ScrollBoundaryDeciderAdapter();

    public RefreshContentWrapper(View view) {
        this.mRealContentView = view;
        this.mContentView = view;
        view.setTag(1685825348, TAG_REFRESH_CONTENT_WRAPPER);
    }

    public RefreshContentWrapper(Context context) {
        View view = new View(context);
        this.mRealContentView = view;
        this.mContentView = view;
        view.setTag(1685825348, TAG_REFRESH_CONTENT_WRAPPER);
    }

    public static boolean isTagedContent(View view) {
        return TAG_REFRESH_CONTENT_WRAPPER.equals(view.getTag(1685825348));
    }

    protected void findScrollableView(View view, RefreshKernel refreshKernel) {
        View viewFindScrollableViewInternal = findScrollableViewInternal(view, true);
        this.mScrollableView = viewFindScrollableViewInternal;
        try {
            if (viewFindScrollableViewInternal instanceof CoordinatorLayout) {
                refreshKernel.getRefreshLayout().setEnableNestedScroll(false);
                wrapperCoordinatorLayout((CoordinatorLayout) this.mScrollableView, refreshKernel.getRefreshLayout());
            }
        } catch (Throwable unused) {
        }
        try {
            if (this.mScrollableView instanceof ViewPager) {
                wrapperViewPager((ViewPager) this.mScrollableView);
            }
        } catch (Throwable unused2) {
        }
        View view2 = this.mScrollableView;
        if ((view2 instanceof NestedScrollingParent) && !(view2 instanceof NestedScrollingChild)) {
            this.mScrollableView = findScrollableViewInternal(view2, false);
        }
        if (this.mScrollableView == null) {
            this.mScrollableView = view;
        }
    }

    protected void wrapperCoordinatorLayout(CoordinatorLayout coordinatorLayout, final RefreshLayout refreshLayout) {
        for (int childCount = coordinatorLayout.getChildCount() - 1; childCount >= 0; childCount--) {
            View childAt = coordinatorLayout.getChildAt(childCount);
            if (childAt instanceof AppBarLayout) {
                ((AppBarLayout) childAt).addOnOffsetChangedListener(new AppBarLayout.OnOffsetChangedListener() { // from class: com.scwang.smartrefresh.layout.impl.RefreshContentWrapper.1
                    @Override // com.google.android.material.appbar.AppBarLayout.OnOffsetChangedListener, com.google.android.material.appbar.AppBarLayout.BaseOnOffsetChangedListener
                    public void onOffsetChanged(AppBarLayout appBarLayout, int i) {
                        RefreshContentWrapper.this.mEnableRefresh = i >= 0;
                        RefreshContentWrapper.this.mEnableLoadmore = refreshLayout.isEnableLoadmore() && appBarLayout.getTotalScrollRange() + i <= 0;
                    }
                });
            }
        }
    }

    protected void wrapperViewPager(ViewPager viewPager) {
        wrapperViewPager(viewPager, null);
    }

    protected void wrapperViewPager(final ViewPager viewPager, final PagerPrimaryAdapter pagerPrimaryAdapter) {
        viewPager.post(new Runnable() { // from class: com.scwang.smartrefresh.layout.impl.RefreshContentWrapper.2
            int count = 0;
            PagerPrimaryAdapter mAdapter;

            {
                this.mAdapter = pagerPrimaryAdapter;
            }

            @Override // java.lang.Runnable
            public void run() {
                this.count++;
                PagerAdapter adapter = viewPager.getAdapter();
                if (adapter != null) {
                    if (adapter instanceof PagerPrimaryAdapter) {
                        if (adapter != pagerPrimaryAdapter || this.count >= 10) {
                            return;
                        }
                        viewPager.postDelayed(this, 500L);
                        return;
                    }
                    PagerPrimaryAdapter pagerPrimaryAdapter2 = this.mAdapter;
                    if (pagerPrimaryAdapter2 == null) {
                        this.mAdapter = RefreshContentWrapper.this.new PagerPrimaryAdapter(adapter);
                    } else {
                        pagerPrimaryAdapter2.wrapper(adapter);
                    }
                    this.mAdapter.attachViewPager(viewPager);
                    return;
                }
                if (this.count < 10) {
                    viewPager.postDelayed(this, 500L);
                }
            }
        });
    }

    protected View findScrollableViewInternal(View view, boolean z) {
        LinkedBlockingQueue linkedBlockingQueue = new LinkedBlockingQueue(Collections.singletonList(view));
        View view2 = null;
        while (!linkedBlockingQueue.isEmpty() && view2 == null) {
            View view3 = (View) linkedBlockingQueue.poll();
            if (view3 != null) {
                if ((z || view3 != view) && ((view3 instanceof AbsListView) || (view3 instanceof ScrollView) || (view3 instanceof ScrollingView) || (view3 instanceof NestedScrollingChild) || (view3 instanceof NestedScrollingParent) || (view3 instanceof WebView) || (view3 instanceof ViewPager))) {
                    view2 = view3;
                } else if (view3 instanceof ViewGroup) {
                    ViewGroup viewGroup = (ViewGroup) view3;
                    for (int i = 0; i < viewGroup.getChildCount(); i++) {
                        linkedBlockingQueue.add(viewGroup.getChildAt(i));
                    }
                }
            }
        }
        return view2;
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public View getView() {
        return this.mContentView;
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public void moveSpinner(int i) {
        this.mRealContentView.setTranslationY(i);
        View view = this.mFixedHeader;
        if (view != null) {
            view.setTranslationY(Math.max(0, i));
        }
        View view2 = this.mFixedFooter;
        if (view2 != null) {
            view2.setTranslationY(Math.min(0, i));
        }
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public boolean canRefresh() {
        return this.mEnableRefresh && this.mBoundaryAdapter.canRefresh(this.mContentView);
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public boolean canLoadmore() {
        return this.mEnableLoadmore && this.mBoundaryAdapter.canLoadmore(this.mContentView);
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public void measure(int i, int i2) {
        this.mContentView.measure(i, i2);
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public ViewGroup.LayoutParams getLayoutParams() {
        return this.mContentView.getLayoutParams();
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public int getMeasuredWidth() {
        return this.mContentView.getMeasuredWidth();
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public int getMeasuredHeight() {
        return this.mContentView.getMeasuredHeight();
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public void layout(int i, int i2, int i3, int i4) {
        this.mContentView.layout(i, i2, i3, i4);
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public View getScrollableView() {
        return this.mScrollableView;
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public void onActionDown(MotionEvent motionEvent) {
        MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
        this.mMotionEvent = motionEventObtain;
        motionEventObtain.offsetLocation(-this.mContentView.getLeft(), -this.mContentView.getTop());
        this.mBoundaryAdapter.setActionEvent(this.mMotionEvent);
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public void onActionUpOrCancel() {
        this.mMotionEvent = null;
        this.mBoundaryAdapter.setActionEvent(null);
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public void setupComponent(RefreshKernel refreshKernel, View view, View view2) {
        findScrollableView(this.mContentView, refreshKernel);
        try {
            if (this.mScrollableView instanceof RecyclerView) {
                new RecyclerViewScrollComponent(refreshKernel).attach((RecyclerView) this.mScrollableView);
            }
        } catch (Throwable unused) {
        }
        try {
            if (this.mScrollableView instanceof NestedScrollView) {
                new NestedScrollViewScrollComponent(refreshKernel).attach((NestedScrollView) this.mScrollableView);
            }
        } catch (Throwable unused2) {
        }
        if (this.mScrollableView instanceof AbsListView) {
            new AbsListViewScrollComponent(refreshKernel).attach((AbsListView) this.mScrollableView);
        } else if (Build.VERSION.SDK_INT >= 23 && this.mScrollableView != null) {
            new Api23ViewScrollComponent(refreshKernel).attach(this.mScrollableView);
        }
        if (view == null && view2 == null) {
            return;
        }
        this.mFixedHeader = view;
        this.mFixedFooter = view2;
        FrameLayout frameLayout = new FrameLayout(this.mContentView.getContext());
        refreshKernel.getRefreshLayout().getLayout().removeView(this.mContentView);
        ViewGroup.LayoutParams layoutParams = this.mContentView.getLayoutParams();
        frameLayout.addView(this.mContentView, -1, -1);
        refreshKernel.getRefreshLayout().getLayout().addView(frameLayout, layoutParams);
        this.mContentView = frameLayout;
        if (view != null) {
            view.setClickable(true);
            ViewGroup.LayoutParams layoutParams2 = view.getLayoutParams();
            ViewGroup viewGroup = (ViewGroup) view.getParent();
            int iIndexOfChild = viewGroup.indexOfChild(view);
            viewGroup.removeView(view);
            layoutParams2.height = measureViewHeight(view);
            viewGroup.addView(new Space(this.mContentView.getContext()), iIndexOfChild, layoutParams2);
            frameLayout.addView(view);
        }
        if (view2 != null) {
            view2.setClickable(true);
            ViewGroup.LayoutParams layoutParams3 = view2.getLayoutParams();
            ViewGroup viewGroup2 = (ViewGroup) view2.getParent();
            int iIndexOfChild2 = viewGroup2.indexOfChild(view2);
            viewGroup2.removeView(view2);
            FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams(layoutParams3);
            layoutParams3.height = measureViewHeight(view2);
            viewGroup2.addView(new Space(this.mContentView.getContext()), iIndexOfChild2, layoutParams3);
            layoutParams4.gravity = 80;
            frameLayout.addView(view2, layoutParams4);
        }
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public void onInitialHeaderAndFooter(int i, int i2) {
        this.mHeaderHeight = i;
        this.mFooterHeight = i2;
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public void setScrollBoundaryDecider(ScrollBoundaryDecider scrollBoundaryDecider) {
        if (scrollBoundaryDecider instanceof ScrollBoundaryDeciderAdapter) {
            this.mBoundaryAdapter = (ScrollBoundaryDeciderAdapter) scrollBoundaryDecider;
        } else {
            this.mBoundaryAdapter.setScrollBoundaryDecider(scrollBoundaryDecider);
        }
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public void setEnableLoadmoreWhenContentNotFull(boolean z) {
        this.mBoundaryAdapter.setEnableLoadmoreWhenContentNotFull(z);
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshContent
    public ValueAnimator.AnimatorUpdateListener onLoadingFinish(final RefreshKernel refreshKernel, final int i, int i2, final int i3) {
        if (this.mScrollableView == null || !refreshKernel.getRefreshLayout().isEnableScrollContentWhenLoaded() || !ScrollBoundaryUtil.canScrollDown(this.mScrollableView)) {
            return null;
        }
        View view = this.mScrollableView;
        if (!(view instanceof AbsListView) || (view instanceof ListView) || Build.VERSION.SDK_INT >= 19) {
            return new ValueAnimator.AnimatorUpdateListener() { // from class: com.scwang.smartrefresh.layout.impl.RefreshContentWrapper.4
                int lastValue;

                {
                    this.lastValue = refreshKernel.getSpinner();
                }

                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public void onAnimationUpdate(ValueAnimator valueAnimator) {
                    View childAt;
                    int iIntValue = ((Integer) valueAnimator.getAnimatedValue()).intValue();
                    try {
                        if (RefreshContentWrapper.this.mScrollableView instanceof ListView) {
                            if (Build.VERSION.SDK_INT >= 19) {
                                ((ListView) RefreshContentWrapper.this.mScrollableView).scrollListBy(iIntValue - this.lastValue);
                            } else {
                                ListView listView = (ListView) RefreshContentWrapper.this.mScrollableView;
                                int firstVisiblePosition = listView.getFirstVisiblePosition();
                                if (firstVisiblePosition == -1 || (childAt = listView.getChildAt(0)) == null) {
                                    return;
                                } else {
                                    listView.setSelectionFromTop(firstVisiblePosition, childAt.getTop() - (iIntValue - this.lastValue));
                                }
                            }
                        } else {
                            RefreshContentWrapper.this.mScrollableView.scrollBy(0, iIntValue - this.lastValue);
                        }
                    } catch (Throwable unused) {
                    }
                    this.lastValue = iIntValue;
                }
            };
        }
        if (i2 > 0) {
            refreshKernel.getRefreshLayout().getLayout().postDelayed(new Runnable() { // from class: com.scwang.smartrefresh.layout.impl.RefreshContentWrapper.3
                @Override // java.lang.Runnable
                public void run() {
                    ((AbsListView) RefreshContentWrapper.this.mScrollableView).smoothScrollBy(i, i3);
                }
            }, i2);
        } else {
            ((AbsListView) this.mScrollableView).smoothScrollBy(i, i3);
        }
        return null;
    }

    protected class Api23ViewScrollComponent implements View.OnScrollChangeListener {
        RefreshKernel kernel;
        View.OnScrollChangeListener mScrollListener;
        long lastTime = 0;
        long lastTimeOld = 0;
        int lastScrollY = 0;
        int lastOldScrollY = 0;

        Api23ViewScrollComponent(RefreshKernel refreshKernel) {
            this.kernel = refreshKernel;
        }

        @Override // android.view.View.OnScrollChangeListener
        public void onScrollChange(View view, int i, int i2, int i3, int i4) {
            View.OnScrollChangeListener onScrollChangeListener = this.mScrollListener;
            if (onScrollChangeListener != null) {
                onScrollChangeListener.onScrollChange(view, i, i2, i3, i4);
            }
            if (this.lastScrollY == i2 && this.lastOldScrollY == i4) {
                return;
            }
            RefreshLayout refreshLayout = this.kernel.getRefreshLayout();
            boolean z = refreshLayout.isEnableOverScrollBounce() || refreshLayout.isRefreshing() || refreshLayout.isLoading();
            if (i2 <= 0 && i4 > 0 && RefreshContentWrapper.this.mMotionEvent == null && this.lastTime - this.lastTimeOld > 1000 && z && refreshLayout.isEnableRefresh()) {
                this.kernel.animSpinnerBounce(Math.min(((this.lastOldScrollY - i4) * 16000) / ((int) ((this.lastTime - this.lastTimeOld) / 1000.0f)), RefreshContentWrapper.this.mHeaderHeight));
            } else if (i4 < i2 && RefreshContentWrapper.this.mMotionEvent == null && refreshLayout.isEnableLoadmore()) {
                if (!refreshLayout.isLoadmoreFinished() && refreshLayout.isEnableAutoLoadmore() && !refreshLayout.isEnablePureScrollMode() && refreshLayout.getState() == RefreshState.None && !ScrollBoundaryUtil.canScrollDown(view)) {
                    this.kernel.getRefreshLayout().autoLoadmore(0, 1.0f);
                } else if (z && this.lastTime - this.lastTimeOld > 1000 && !ScrollBoundaryUtil.canScrollDown(view)) {
                    this.kernel.animSpinnerBounce(Math.max(((this.lastOldScrollY - i4) * 16000) / ((int) ((this.lastTime - this.lastTimeOld) / 1000.0f)), -RefreshContentWrapper.this.mFooterHeight));
                }
            }
            this.lastScrollY = i2;
            this.lastOldScrollY = i4;
            this.lastTimeOld = this.lastTime;
            this.lastTime = System.nanoTime();
        }

        void attach(View view) {
            Field[] declaredFields = View.class.getDeclaredFields();
            if (declaredFields != null) {
                for (Field field : declaredFields) {
                    if (View.OnScrollChangeListener.class.equals(field.getType())) {
                        try {
                            field.setAccessible(true);
                            Object obj = field.get(view);
                            if (obj != null && !view.equals(obj)) {
                                this.mScrollListener = (View.OnScrollChangeListener) obj;
                            }
                        } catch (IllegalAccessException e) {
                            e.printStackTrace();
                        }
                    }
                }
            }
            view.setOnScrollChangeListener(RefreshContentWrapper.this.new Api23ViewScrollComponent(this.kernel));
        }
    }

    protected class NestedScrollViewScrollComponent implements NestedScrollView.OnScrollChangeListener {
        RefreshKernel kernel;
        NestedScrollView.OnScrollChangeListener mScrollChangeListener;
        long lastTime = 0;
        long lastTimeOld = 0;
        int lastScrollY = 0;
        int lastOldScrollY = 0;

        NestedScrollViewScrollComponent(RefreshKernel refreshKernel) {
            this.kernel = refreshKernel;
        }

        @Override // androidx.core.widget.NestedScrollView.OnScrollChangeListener
        public void onScrollChange(NestedScrollView nestedScrollView, int i, int i2, int i3, int i4) {
            NestedScrollView.OnScrollChangeListener onScrollChangeListener = this.mScrollChangeListener;
            if (onScrollChangeListener != null) {
                onScrollChangeListener.onScrollChange(nestedScrollView, i, i2, i3, i4);
            }
            if (this.lastScrollY == i2 && this.lastOldScrollY == i4) {
                return;
            }
            RefreshLayout refreshLayout = this.kernel.getRefreshLayout();
            boolean z = refreshLayout.isEnableOverScrollBounce() || refreshLayout.isRefreshing() || refreshLayout.isLoading();
            if (i2 <= 0 && i4 > 0 && RefreshContentWrapper.this.mMotionEvent == null && this.lastTime - this.lastTimeOld > 1000 && z && refreshLayout.isEnableRefresh()) {
                this.kernel.animSpinnerBounce(Math.min(((this.lastOldScrollY - i4) * 16000) / ((int) ((this.lastTime - this.lastTimeOld) / 1000.0f)), RefreshContentWrapper.this.mHeaderHeight));
            } else if (i4 < i2 && RefreshContentWrapper.this.mMotionEvent == null && refreshLayout.isEnableLoadmore()) {
                if (!refreshLayout.isLoadmoreFinished() && refreshLayout.isEnableAutoLoadmore() && !refreshLayout.isEnablePureScrollMode() && refreshLayout.getState() == RefreshState.None && !ScrollBoundaryUtil.canScrollDown(nestedScrollView)) {
                    this.kernel.getRefreshLayout().autoLoadmore(0, 1.0f);
                } else if (z && this.lastTime - this.lastTimeOld > 1000 && !ScrollBoundaryUtil.canScrollDown(RefreshContentWrapper.this.mScrollableView)) {
                    this.kernel.animSpinnerBounce(Math.max(((this.lastOldScrollY - i4) * 16000) / ((int) ((this.lastTime - this.lastTimeOld) / 1000.0f)), -RefreshContentWrapper.this.mFooterHeight));
                }
            }
            this.lastScrollY = i2;
            this.lastOldScrollY = i4;
            this.lastTimeOld = this.lastTime;
            this.lastTime = System.nanoTime();
        }

        void attach(NestedScrollView nestedScrollView) {
            Field[] declaredFields = NestedScrollView.class.getDeclaredFields();
            if (declaredFields != null) {
                for (Field field : declaredFields) {
                    if (NestedScrollView.OnScrollChangeListener.class.equals(field.getType())) {
                        try {
                            field.setAccessible(true);
                            Object obj = field.get(nestedScrollView);
                            if (obj != null && !nestedScrollView.equals(obj)) {
                                this.mScrollChangeListener = (NestedScrollView.OnScrollChangeListener) obj;
                            }
                        } catch (IllegalAccessException e) {
                            e.printStackTrace();
                        }
                    }
                }
            }
            nestedScrollView.setOnScrollChangeListener(this);
        }
    }

    protected class AbsListViewScrollComponent implements AbsListView.OnScrollListener {
        RefreshKernel kernel;
        int lastScrollDy;
        int lastScrolly;
        AbsListView.OnScrollListener mScrollListener;
        SparseArray<ItemRecod> recordSp = new SparseArray<>(0);
        int scrollDy;
        int scrollY;

        AbsListViewScrollComponent(RefreshKernel refreshKernel) {
            this.kernel = refreshKernel;
        }

        @Override // android.widget.AbsListView.OnScrollListener
        public void onScrollStateChanged(AbsListView absListView, int i) {
            AbsListView.OnScrollListener onScrollListener = this.mScrollListener;
            if (onScrollListener != null) {
                onScrollListener.onScrollStateChanged(absListView, i);
            }
        }

        @Override // android.widget.AbsListView.OnScrollListener
        public void onScroll(AbsListView absListView, int i, int i2, int i3) {
            int lastVisiblePosition;
            AbsListView.OnScrollListener onScrollListener = this.mScrollListener;
            if (onScrollListener != null) {
                onScrollListener.onScroll(absListView, i, i2, i3);
            }
            this.lastScrolly = this.scrollY;
            this.lastScrollDy = this.scrollDy;
            int scrollY = getScrollY(absListView, i);
            this.scrollY = scrollY;
            int i4 = this.lastScrolly - scrollY;
            this.scrollDy = i4;
            int i5 = this.lastScrollDy + i4;
            if (i3 <= 0 || RefreshContentWrapper.this.mMotionEvent != null) {
                return;
            }
            RefreshLayout refreshLayout = this.kernel.getRefreshLayout();
            if (i5 > 0) {
                if (i == 0 && refreshLayout.isEnableRefresh()) {
                    if ((refreshLayout.isEnableOverScrollBounce() || refreshLayout.isRefreshing()) && !ScrollBoundaryUtil.canScrollUp(absListView)) {
                        this.kernel.animSpinnerBounce(Math.min(i5, RefreshContentWrapper.this.mHeaderHeight));
                        return;
                    }
                    return;
                }
                return;
            }
            if (i5 >= 0 || (lastVisiblePosition = absListView.getLastVisiblePosition()) != i3 - 1 || lastVisiblePosition <= 0 || !refreshLayout.isEnableLoadmore() || ScrollBoundaryUtil.canScrollDown(absListView)) {
                return;
            }
            if (refreshLayout.getState() == RefreshState.None && refreshLayout.isEnableAutoLoadmore() && !refreshLayout.isLoadmoreFinished() && !refreshLayout.isEnablePureScrollMode()) {
                refreshLayout.autoLoadmore(0, 1.0f);
            } else if (refreshLayout.isEnableOverScrollBounce() || refreshLayout.isLoading()) {
                this.kernel.animSpinnerBounce(Math.max(i5, -RefreshContentWrapper.this.mFooterHeight));
            }
        }

        void attach(AbsListView absListView) {
            Field[] declaredFields = AbsListView.class.getDeclaredFields();
            if (declaredFields != null) {
                for (Field field : declaredFields) {
                    if (AbsListView.OnScrollListener.class.equals(field.getType())) {
                        try {
                            field.setAccessible(true);
                            Object obj = field.get(absListView);
                            if (obj != null && !absListView.equals(obj)) {
                                this.mScrollListener = (AbsListView.OnScrollListener) obj;
                            }
                        } catch (IllegalAccessException e) {
                            e.printStackTrace();
                        }
                    }
                }
            }
            absListView.setOnScrollListener(this);
        }

        protected int getScrollY(AbsListView absListView, int i) {
            View childAt = absListView.getChildAt(0);
            if (childAt == null) {
                return 0;
            }
            ItemRecod itemRecod = this.recordSp.get(i);
            if (itemRecod == null) {
                itemRecod = new ItemRecod();
            }
            itemRecod.height = childAt.getHeight();
            itemRecod.top = childAt.getTop();
            this.recordSp.append(i, itemRecod);
            int i2 = 0;
            int i3 = 0;
            for (int i4 = 0; i4 < i; i4++) {
                ItemRecod itemRecod2 = this.recordSp.get(i4);
                if (itemRecod2 != null) {
                    i2 += itemRecod2.height;
                    i3 = itemRecod2.height;
                } else {
                    i2 += i3;
                }
            }
            ItemRecod itemRecod3 = this.recordSp.get(i);
            if (itemRecod3 == null) {
                itemRecod3 = new ItemRecod();
            }
            return i2 - itemRecod3.top;
        }

        class ItemRecod {
            int height = 0;
            int top = 0;

            ItemRecod() {
            }
        }
    }

    protected class RecyclerViewScrollComponent extends RecyclerView.OnScrollListener {
        RefreshKernel kernel;

        @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
        public void onScrollStateChanged(RecyclerView recyclerView, int i) {
        }

        RecyclerViewScrollComponent(RefreshKernel refreshKernel) {
            this.kernel = refreshKernel;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
        public void onScrolled(RecyclerView recyclerView, int i, int i2) {
            if (RefreshContentWrapper.this.mMotionEvent == null) {
                RefreshLayout refreshLayout = this.kernel.getRefreshLayout();
                if (i2 < 0 && refreshLayout.isEnableRefresh() && ((refreshLayout.isEnableOverScrollBounce() || refreshLayout.isRefreshing()) && !ScrollBoundaryUtil.canScrollUp(recyclerView))) {
                    this.kernel.animSpinnerBounce(Math.min((-i2) * 2, RefreshContentWrapper.this.mHeaderHeight));
                    return;
                }
                if (i2 <= 0 || !refreshLayout.isEnableLoadmore() || ScrollBoundaryUtil.canScrollDown(recyclerView)) {
                    return;
                }
                if (refreshLayout.getState() == RefreshState.None && refreshLayout.isEnableAutoLoadmore() && !refreshLayout.isLoadmoreFinished() && !refreshLayout.isEnablePureScrollMode()) {
                    refreshLayout.autoLoadmore(0, 1.0f);
                } else if (refreshLayout.isEnableOverScrollBounce() || refreshLayout.isLoading()) {
                    this.kernel.animSpinnerBounce(Math.max((-i2) * 2, -RefreshContentWrapper.this.mFooterHeight));
                }
            }
        }

        void attach(RecyclerView recyclerView) {
            recyclerView.addOnScrollListener(this);
        }
    }

    protected static int measureViewHeight(View view) {
        int iMakeMeasureSpec;
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams == null) {
            layoutParams = new ViewGroup.LayoutParams(-1, -2);
        }
        int childMeasureSpec = ViewGroup.getChildMeasureSpec(0, 0, layoutParams.width);
        if (layoutParams.height > 0) {
            iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(layoutParams.height, BasicMeasure.EXACTLY);
        } else {
            iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(0, 0);
        }
        view.measure(childMeasureSpec, iMakeMeasureSpec);
        return view.getMeasuredHeight();
    }

    protected class PagerPrimaryAdapter extends PagerAdapterWrapper {
        protected ViewPager mViewPager;

        PagerPrimaryAdapter(PagerAdapter pagerAdapter) {
            super(pagerAdapter);
        }

        void wrapper(PagerAdapter pagerAdapter) {
            this.wrapped = pagerAdapter;
        }

        @Override // androidx.viewpager.widget.PagerAdapterWrapper
        public void attachViewPager(ViewPager viewPager) {
            this.mViewPager = viewPager;
            super.attachViewPager(viewPager);
        }

        @Override // androidx.viewpager.widget.PagerAdapterWrapper, androidx.viewpager.widget.PagerAdapter
        public void setViewPagerObserver(DataSetObserver dataSetObserver) {
            super.setViewPagerObserver(dataSetObserver);
            if (dataSetObserver == null) {
                RefreshContentWrapper.this.wrapperViewPager(this.mViewPager, this);
            }
        }

        @Override // androidx.viewpager.widget.PagerAdapterWrapper, androidx.viewpager.widget.PagerAdapter
        public void setPrimaryItem(ViewGroup viewGroup, int i, Object obj) {
            super.setPrimaryItem(viewGroup, i, obj);
            if (obj instanceof View) {
                RefreshContentWrapper.this.mScrollableView = (View) obj;
            } else if (obj instanceof Fragment) {
                RefreshContentWrapper.this.mScrollableView = ((Fragment) obj).getView();
            }
            if (RefreshContentWrapper.this.mScrollableView != null) {
                RefreshContentWrapper refreshContentWrapper = RefreshContentWrapper.this;
                refreshContentWrapper.mScrollableView = refreshContentWrapper.findScrollableViewInternal(refreshContentWrapper.mScrollableView, true);
                if (!(RefreshContentWrapper.this.mScrollableView instanceof NestedScrollingParent) || (RefreshContentWrapper.this.mScrollableView instanceof NestedScrollingChild)) {
                    return;
                }
                RefreshContentWrapper refreshContentWrapper2 = RefreshContentWrapper.this;
                refreshContentWrapper2.mScrollableView = refreshContentWrapper2.findScrollableViewInternal(refreshContentWrapper2.mScrollableView, false);
            }
        }
    }
}
