.class public Lcom/taobao/application/common/data/d;
.super Lcom/taobao/application/common/data/a;
.source "BackgroundForegroundHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Lcom/taobao/application/common/data/a;-><init>()V

    return-void
.end method


# virtual methods
.method public c(Z)V
    .locals 2

    .line 12
    iget-object v0, p0, Lcom/taobao/application/common/data/d;->preferences:Lcom/taobao/application/common/impl/AppPreferencesImpl;

    const-string v1, "isInBackground"

    invoke-virtual {v0, v1, p1}, Lcom/taobao/application/common/impl/AppPreferencesImpl;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public d(Z)V
    .locals 2

    .line 16
    iget-object v0, p0, Lcom/taobao/application/common/data/d;->preferences:Lcom/taobao/application/common/impl/AppPreferencesImpl;

    const-string v1, "isFullInBackground"

    invoke-virtual {v0, v1, p1}, Lcom/taobao/application/common/impl/AppPreferencesImpl;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method
