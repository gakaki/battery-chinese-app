.class final Lcom/amap/api/col/3l/l$b$1;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/l$b;->a(Lcom/amap/api/col/3l/au;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/ef;

.field final synthetic b:Lcom/amap/api/col/3l/l$b;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/l$b;Lcom/amap/api/col/3l/ef;)V
    .locals 0

    .line 5977
    iput-object p1, p0, Lcom/amap/api/col/3l/l$b$1;->b:Lcom/amap/api/col/3l/l$b;

    iput-object p2, p0, Lcom/amap/api/col/3l/l$b$1;->a:Lcom/amap/api/col/3l/ef;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 5981
    iget-object v0, p0, Lcom/amap/api/col/3l/l$b$1;->a:Lcom/amap/api/col/3l/ef;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ef;->a(Z)V

    return-void
.end method
