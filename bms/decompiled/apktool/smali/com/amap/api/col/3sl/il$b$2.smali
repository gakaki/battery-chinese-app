.class final Lcom/amap/api/col/3sl/il$b$2;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "DeviceInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/il$b;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/il$b;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/il$b;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/il$b$2;->a:Lcom/amap/api/col/3sl/il$b;

    .line 2012
    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAvailable(Landroid/net/Network;)V
    .locals 0

    .line 2022
    invoke-super {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;->onAvailable(Landroid/net/Network;)V

    .line 2024
    invoke-static {}, Lcom/amap/api/col/3sl/il;->q()V

    return-void
.end method

.method public final onLost(Landroid/net/Network;)V
    .locals 0

    .line 2015
    invoke-super {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;->onLost(Landroid/net/Network;)V

    .line 2017
    invoke-static {}, Lcom/amap/api/col/3sl/il;->q()V

    return-void
.end method
