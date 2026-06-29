.class Lcom/taobao/monitor/impl/data/l;
.super Ljava/lang/Object;
.source "ViewUtils.java"


# static fields
.field private static a:Ljava/lang/reflect/Field;

.field static g:I

.field static h:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->context()Landroid/content/Context;

    move-result-object v0

    const-string v1, "window"

    .line 24
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 25
    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v1

    sput v1, Lcom/taobao/monitor/impl/data/l;->h:I

    .line 26
    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v0

    sput v0, Lcom/taobao/monitor/impl/data/l;->g:I

    .line 29
    :try_start_0
    const-class v0, Landroid/view/ViewGroup;

    const-string v1, "mChildren"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/taobao/monitor/impl/data/l;->a:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 32
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method static a(Landroid/view/View;Landroid/view/View;)Z
    .locals 5

    .line 72
    invoke-static {p0, p1}, Lcom/taobao/monitor/impl/data/l;->a(Landroid/view/View;Landroid/view/View;)[I

    move-result-object p1

    const/4 v0, 0x1

    .line 74
    aget v1, p1, v0

    .line 75
    aget v2, p1, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    const/4 v3, 0x0

    .line 77
    aget v4, p1, v3

    .line 78
    aget p1, p1, v3

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    add-int/2addr p1, p0

    .line 80
    sget p0, Lcom/taobao/monitor/impl/data/l;->h:I

    if-gt v1, p0, :cond_0

    if-ltz v2, :cond_0

    if-ltz p1, :cond_0

    sget p0, Lcom/taobao/monitor/impl/data/l;->g:I

    if-gt v4, p0, :cond_0

    sub-int/2addr v2, v1

    if-lez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static a(Landroid/view/View;Landroid/view/View;)[I
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 92
    fill-array-data v0, :array_0

    :goto_0
    if-eq p0, p1, :cond_0

    const/4 v1, 0x1

    .line 97
    aget v2, v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v3

    add-int/2addr v2, v3

    aput v2, v0, v1

    const/4 v1, 0x0

    .line 98
    aget v2, v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v3

    add-int/2addr v2, v3

    aput v2, v0, v1

    .line 99
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 100
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_0

    .line 101
    check-cast p0, Landroid/view/View;

    goto :goto_0

    :cond_0
    return-object v0

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method static a(Landroid/view/ViewGroup;)[Landroid/view/View;
    .locals 4

    .line 45
    :try_start_0
    sget-object v0, Lcom/taobao/monitor/impl/data/l;->a:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/view/View;

    check-cast v0, [Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    nop

    .line 51
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 53
    new-array v1, v0, [Landroid/view/View;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 55
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method
