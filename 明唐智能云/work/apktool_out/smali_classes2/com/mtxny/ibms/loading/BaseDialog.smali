.class public Lcom/mtxny/ibms/loading/BaseDialog;
.super Landroid/app/Dialog;
.source "BaseDialog.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/loading/BaseDialog$SimpleClickListener;,
        Lcom/mtxny/ibms/loading/BaseDialog$OnClickListener;
    }
.end annotation


# static fields
.field private static mDialogStack:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mtxny/ibms/loading/BaseDialog;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private mActivityLifecycleCallbacksHelper:Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;

.field private mDialogWidth:I

.field private mDismissDelay:Ljava/lang/Runnable;

.field protected mMutex:Z

.field protected mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

.field protected mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

.field protected needResize:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 395
    new-instance p2, Lcom/mtxny/ibms/loading/BaseDialog$4;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/loading/BaseDialog$4;-><init>(Lcom/mtxny/ibms/loading/BaseDialog;)V

    iput-object p2, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mActivityLifecycleCallbacksHelper:Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;

    .line 50
    new-instance p2, Lcom/mtxny/ibms/loading/BaseDialog$1;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/loading/BaseDialog$1;-><init>(Lcom/mtxny/ibms/loading/BaseDialog;)V

    invoke-super {p0, p2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 68
    instance-of p2, p1, Landroid/app/Activity;

    if-eqz p2, :cond_0

    .line 69
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/loading/BaseDialog;->setOwnerActivity(Landroid/app/Activity;)V

    goto :goto_0

    .line 70
    :cond_0
    instance-of p2, p1, Landroid/content/ContextWrapper;

    if-eqz p2, :cond_1

    .line 71
    check-cast p1, Landroid/content/ContextWrapper;

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    .line 72
    instance-of p2, p1, Landroid/app/Activity;

    if-eqz p2, :cond_1

    .line 73
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/loading/BaseDialog;->setOwnerActivity(Landroid/app/Activity;)V

    .line 77
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->getOwnerActivity()Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 78
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->getOwnerActivity()Landroid/app/Activity;

    move-result-object p1

    const p2, 0x1020002

    invoke-virtual {p1, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 80
    invoke-virtual {p1, p0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :cond_2
    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/loading/BaseDialog;)Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mActivityLifecycleCallbacksHelper:Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;

    return-object p0
.end method

.method public static dismiss(Ljava/lang/Class;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/mtxny/ibms/loading/BaseDialog;",
            ">;)V"
        }
    .end annotation

    .line 320
    sget-object v0, Lcom/mtxny/ibms/loading/BaseDialog;->mDialogStack:Ljava/util/concurrent/ConcurrentLinkedQueue;

    if-nez v0, :cond_0

    return-void

    .line 324
    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 325
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 326
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 329
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/mtxny/ibms/loading/BaseDialog;

    :cond_2
    if-eqz v2, :cond_1

    if-eqz p0, :cond_3

    .line 335
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 336
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 337
    invoke-virtual {v2}, Lcom/mtxny/ibms/loading/BaseDialog;->dismiss()V

    goto :goto_0

    .line 340
    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 341
    invoke-virtual {v2}, Lcom/mtxny/ibms/loading/BaseDialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    goto :goto_0

    :cond_4
    if-nez p0, :cond_5

    .line 349
    sget-object p0, Lcom/mtxny/ibms/loading/BaseDialog;->mDialogStack:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    :cond_5
    return-void
.end method

.method public static getDialogCount()I
    .locals 1

    .line 367
    sget-object v0, Lcom/mtxny/ibms/loading/BaseDialog;->mDialogStack:Ljava/util/concurrent/ConcurrentLinkedQueue;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 371
    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result v0

    return v0
.end method

.method public static getTopDialog()Lcom/mtxny/ibms/loading/BaseDialog;
    .locals 2

    .line 354
    sget-object v0, Lcom/mtxny/ibms/loading/BaseDialog;->mDialogStack:Ljava/util/concurrent/ConcurrentLinkedQueue;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 358
    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    .line 360
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/loading/BaseDialog;

    return-object v0

    :cond_1
    return-object v1
.end method

.method private static popDialog(Lcom/mtxny/ibms/loading/BaseDialog;)V
    .locals 3

    .line 385
    sget-object v0, Lcom/mtxny/ibms/loading/BaseDialog;->mDialogStack:Ljava/util/concurrent/ConcurrentLinkedQueue;

    if-eqz v0, :cond_1

    .line 386
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_0

    .line 387
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_0

    .line 388
    sget-object p0, Lcom/mtxny/ibms/loading/BaseDialog;->mDialogStack:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p0, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method private static pushDialog(Lcom/mtxny/ibms/loading/BaseDialog;)V
    .locals 2

    .line 375
    sget-object v0, Lcom/mtxny/ibms/loading/BaseDialog;->mDialogStack:Ljava/util/concurrent/ConcurrentLinkedQueue;

    if-nez v0, :cond_0

    .line 376
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Lcom/mtxny/ibms/loading/BaseDialog;->mDialogStack:Ljava/util/concurrent/ConcurrentLinkedQueue;

    :cond_0
    if-eqz p0, :cond_1

    .line 380
    sget-object v0, Lcom/mtxny/ibms/loading/BaseDialog;->mDialogStack:Ljava/util/concurrent/ConcurrentLinkedQueue;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method


# virtual methods
.method public final dismiss()V
    .locals 2

    .line 261
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->interceptDismiss()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 265
    :cond_0
    :try_start_0
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    .line 266
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mDismissDelay:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 267
    iput-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mDismissDelay:Ljava/lang/Runnable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 269
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 273
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->onDismiss()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 275
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 278
    :goto_1
    invoke-static {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->popDialog(Lcom/mtxny/ibms/loading/BaseDialog;)V

    return-void
.end method

.method public fireClickEvent(I)Z
    .locals 1

    const/4 v0, 0x0

    .line 144
    invoke-virtual {p0, p1, v0}, Lcom/mtxny/ibms/loading/BaseDialog;->fireClickEvent(ILjava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public fireClickEvent(ILjava/lang/Object;)Z
    .locals 2

    .line 148
    iget-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz v0, :cond_1

    .line 149
    instance-of v1, v0, Lcom/mtxny/ibms/loading/BaseDialog$OnClickListener;

    if-eqz v1, :cond_0

    .line 150
    check-cast v0, Lcom/mtxny/ibms/loading/BaseDialog$OnClickListener;

    invoke-interface {v0, p0, p1, p2}, Lcom/mtxny/ibms/loading/BaseDialog$OnClickListener;->onClick(Landroid/content/DialogInterface;ILjava/lang/Object;)V

    goto :goto_0

    .line 152
    :cond_0
    invoke-interface {v0, p0, p1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public getContext2()Landroid/content/Context;
    .locals 1

    .line 86
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->getOwnerActivity()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_0

    .line 87
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public getOrientation()I
    .locals 3

    .line 99
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 102
    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x3

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    return v1

    :cond_1
    :goto_0
    const/4 v0, 0x2

    return v0
.end method

.method public interceptDismiss()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 198
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    .line 200
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->getOwnerActivity()Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 201
    iget-object p1, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mActivityLifecycleCallbacksHelper:Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;

    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->getOwnerActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->attach(Landroid/app/Application;)V

    :cond_0
    return-void
.end method

.method protected onDismiss()V
    .locals 0

    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 208
    iget-boolean p1, p0, Lcom/mtxny/ibms/loading/BaseDialog;->needResize:Z

    if-nez p1, :cond_0

    return-void

    .line 212
    :cond_0
    iget p1, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mDialogWidth:I

    sub-int/2addr p4, p2

    if-eq p1, p4, :cond_1

    if-lez p4, :cond_1

    .line 213
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 214
    iput p4, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mDialogWidth:I

    .line 215
    iput p4, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 216
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_1
    return-void
.end method

.method protected onPause()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 0

    return-void
.end method

.method protected onShow()V
    .locals 0

    return-void
.end method

.method protected onStart()V
    .locals 0

    .line 308
    invoke-super {p0}, Landroid/app/Dialog;->onStart()V

    .line 309
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->onResume()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    .line 314
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->onPause()V

    .line 315
    invoke-super {p0}, Landroid/app/Dialog;->onStop()V

    return-void
.end method

.method public setAlpha(F)V
    .locals 1

    const/4 v0, 0x1

    .line 123
    invoke-virtual {p0, p1, v0}, Lcom/mtxny/ibms/loading/BaseDialog;->setAlpha(FZ)V

    return-void
.end method

.method public setAlpha(FZ)V
    .locals 2

    if-eqz p2, :cond_0

    .line 129
    :try_start_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 130
    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const-wide/16 v0, 0xc8

    .line 131
    invoke-virtual {p2, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    .line 132
    invoke-virtual {p2, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 134
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/View;->setAlpha(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public setMutex(Z)V
    .locals 0

    .line 119
    iput-boolean p1, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mMutex:Z

    return-void
.end method

.method public setOnClickListener(Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    return-void
.end method

.method public setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    return-void
.end method

.method public final show()V
    .locals 1

    const/4 v0, 0x0

    .line 222
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/loading/BaseDialog;->show(I)V

    return-void
.end method

.method public final show(I)V
    .locals 4

    .line 226
    iget-boolean v0, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mMutex:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/mtxny/ibms/loading/BaseDialog;->getDialogCount()I

    move-result v0

    if-lez v0, :cond_0

    return-void

    .line 231
    :cond_0
    :try_start_0
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    .line 233
    iget-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mDismissDelay:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    .line 234
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mDismissDelay:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 235
    iput-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mDismissDelay:Ljava/lang/Runnable;

    :cond_1
    if-lez p1, :cond_2

    .line 239
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mtxny/ibms/loading/BaseDialog$3;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/loading/BaseDialog$3;-><init>(Lcom/mtxny/ibms/loading/BaseDialog;)V

    iput-object v1, p0, Lcom/mtxny/ibms/loading/BaseDialog;->mDismissDelay:Ljava/lang/Runnable;

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 247
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 251
    :cond_2
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->onShow()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    .line 253
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 256
    :goto_1
    invoke-static {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->pushDialog(Lcom/mtxny/ibms/loading/BaseDialog;)V

    return-void
.end method

.method public show(Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    .line 174
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/loading/BaseDialog;->setOnClickListener(Landroid/content/DialogInterface$OnClickListener;)V

    .line 175
    new-instance p1, Lcom/mtxny/ibms/loading/BaseDialog$2;

    invoke-direct {p1, p0}, Lcom/mtxny/ibms/loading/BaseDialog$2;-><init>(Lcom/mtxny/ibms/loading/BaseDialog;)V

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/loading/BaseDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 188
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->show()V

    return-void
.end method

.method public show(Landroid/content/DialogInterface$OnShowListener;Landroid/content/DialogInterface$OnDismissListener;)V
    .locals 0

    .line 168
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/loading/BaseDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 169
    invoke-virtual {p0, p2}, Lcom/mtxny/ibms/loading/BaseDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 170
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->show()V

    return-void
.end method

.method public show(Landroid/content/DialogInterface$OnShowListener;Landroid/content/DialogInterface$OnDismissListener;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    .line 162
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/loading/BaseDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 163
    invoke-virtual {p0, p2}, Lcom/mtxny/ibms/loading/BaseDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 164
    invoke-virtual {p0, p3}, Lcom/mtxny/ibms/loading/BaseDialog;->show(Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method
