.class public final Lcom/amap/api/col/3l/ia$b;
.super Ljava/lang/Object;
.source "HttpUrlUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/ia;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public a:Ljava/net/HttpURLConnection;

.field public b:I


# direct methods
.method public constructor <init>(Ljava/net/HttpURLConnection;)V
    .locals 0

    .line 888
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 889
    iput-object p1, p0, Lcom/amap/api/col/3l/ia$b;->a:Ljava/net/HttpURLConnection;

    .line 890
    iget p1, p0, Lcom/amap/api/col/3l/ia$b;->b:I

    iput p1, p0, Lcom/amap/api/col/3l/ia$b;->b:I

    return-void
.end method
