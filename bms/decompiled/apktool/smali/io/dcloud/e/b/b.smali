.class public Lio/dcloud/e/b/b;
.super Ljava/lang/Object;

# interfaces
.implements Lio/dcloud/common/DHInterface/INativeAppInfo;


# instance fields
.field private a:Lio/dcloud/common/DHInterface/IConfusionMgr;

.field private b:Ljava/lang/ref/SoftReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "Landroid/app/Application;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Application;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-direct {p0, p1}, Lio/dcloud/e/b/b;->a(Landroid/app/Application;)V

    iget-object p1, p0, Lio/dcloud/e/b/b;->a:Lio/dcloud/common/DHInterface/IConfusionMgr;

    .line 3
    invoke-direct {p0, p1}, Lio/dcloud/e/b/b;->a(Lio/dcloud/common/DHInterface/IConfusionMgr;)V

    return-void
.end method

.method private a(Landroid/app/Application;)V
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/ref/SoftReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lio/dcloud/e/b/b;->b:Ljava/lang/ref/SoftReference;

    return-void
.end method

.method private a(Lio/dcloud/common/DHInterface/IConfusionMgr;)V
    .locals 0

    if-nez p1, :cond_0

    .line 3
    invoke-static {}, Lio/dcloud/e/c/b;->c()Lio/dcloud/common/DHInterface/IConfusionMgr;

    move-result-object p1

    :cond_0
    iput-object p1, p0, Lio/dcloud/e/b/b;->a:Lio/dcloud/common/DHInterface/IConfusionMgr;

    return-void
.end method


# virtual methods
.method public getApplication()Landroid/app/Application;
    .locals 1

    iget-object v0, p0, Lio/dcloud/e/b/b;->b:Ljava/lang/ref/SoftReference;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Application;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCofusionMgr()Lio/dcloud/common/DHInterface/IConfusionMgr;
    .locals 1

    iget-object v0, p0, Lio/dcloud/e/b/b;->a:Lio/dcloud/common/DHInterface/IConfusionMgr;

    return-object v0
.end method
