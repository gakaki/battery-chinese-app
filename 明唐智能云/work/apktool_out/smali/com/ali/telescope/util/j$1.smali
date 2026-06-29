.class final Lcom/ali/telescope/util/j$1;
.super Lcom/ali/telescope/util/g;
.source "TeleScopeSharePreferences.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/util/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/ali/telescope/util/g<",
        "Lcom/ali/telescope/util/j;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/ali/telescope/util/g;-><init>()V

    return-void
.end method


# virtual methods
.method protected b()Lcom/ali/telescope/util/j;
    .locals 2

    .line 20
    new-instance v0, Lcom/ali/telescope/util/j;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ali/telescope/util/j;-><init>(Lcom/ali/telescope/util/j$1;)V

    return-object v0
.end method

.method protected synthetic create()Ljava/lang/Object;
    .locals 1

    .line 17
    invoke-virtual {p0}, Lcom/ali/telescope/util/j$1;->b()Lcom/ali/telescope/util/j;

    move-result-object v0

    return-object v0
.end method
