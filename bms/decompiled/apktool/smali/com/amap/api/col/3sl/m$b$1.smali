.class final Lcom/amap/api/col/3sl/m$b$1;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m$b;->a(Lcom/amap/api/col/3sl/av;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/eg;

.field final synthetic b:Lcom/amap/api/col/3sl/m$b;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m$b;Lcom/amap/api/col/3sl/eg;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$b$1;->b:Lcom/amap/api/col/3sl/m$b;

    iput-object p2, p0, Lcom/amap/api/col/3sl/m$b$1;->a:Lcom/amap/api/col/3sl/eg;

    .line 5991
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$b$1;->a:Lcom/amap/api/col/3sl/eg;

    const/4 v1, 0x0

    .line 5995
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/eg;->a(Z)V

    return-void
.end method
