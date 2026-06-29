.class final Lcom/amap/api/col/3l/u$d;
.super Lcom/amap/api/col/3l/u$a;
.source "AuthTaskDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/u;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "d"
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 296
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/amap/api/col/3l/u$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 300
    new-instance v0, Lcom/amap/api/col/3l/u$c;

    invoke-direct {v0, p1, p2}, Lcom/amap/api/col/3l/u$c;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/u$d;->a(Lcom/amap/api/col/3l/u$c;)V

    return-void
.end method
