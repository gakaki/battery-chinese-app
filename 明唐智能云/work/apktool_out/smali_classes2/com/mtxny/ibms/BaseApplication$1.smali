.class Lcom/mtxny/ibms/BaseApplication$1;
.super Ljava/lang/Object;
.source "BaseApplication.java"

# interfaces
.implements Lcom/scwang/smartrefresh/layout/api/DefaultRefreshHeaderCreater;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/BaseApplication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createRefreshHeader(Landroid/content/Context;Lcom/scwang/smartrefresh/layout/api/RefreshLayout;)Lcom/scwang/smartrefresh/layout/api/RefreshHeader;
    .locals 1

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 135
    fill-array-data v0, :array_0

    invoke-interface {p2, v0}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->setPrimaryColorsId([I)Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    .line 136
    new-instance p2, Lcom/scwang/smartrefresh/layout/header/ClassicsHeader;

    invoke-direct {p2, p1}, Lcom/scwang/smartrefresh/layout/header/ClassicsHeader;-><init>(Landroid/content/Context;)V

    sget-object p1, Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;->Translate:Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;

    invoke-virtual {p2, p1}, Lcom/scwang/smartrefresh/layout/header/ClassicsHeader;->setSpinnerStyle(Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;)Lcom/scwang/smartrefresh/layout/header/ClassicsHeader;

    move-result-object p1

    return-object p1

    nop

    :array_0
    .array-data 4
        0x7f0600d0
        0x7f06005f
    .end array-data
.end method
