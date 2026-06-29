.class public final Lcom/amap/api/col/3l/cr$a;
.super Ljava/lang/Object;
.source "CustomStyleRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/cr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:[B

.field public b:I

.field public c:Ljava/lang/String;

.field public d:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 233
    iput v0, p0, Lcom/amap/api/col/3l/cr$a;->b:I

    const/4 v0, 0x0

    .line 235
    iput-object v0, p0, Lcom/amap/api/col/3l/cr$a;->c:Ljava/lang/String;

    const/4 v0, 0x0

    .line 236
    iput-boolean v0, p0, Lcom/amap/api/col/3l/cr$a;->d:Z

    return-void
.end method
