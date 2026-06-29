.class final Lcom/amap/api/col/3sl/ga;
.super Ljava/lang/Object;
.source "ManifestResult.java"


# instance fields
.field private a:Z

.field private b:Z


# direct methods
.method public constructor <init>(ZZ)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ga;->a:Z

    iput-boolean p2, p0, Lcom/amap/api/col/3sl/ga;->b:Z

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ga;->b:Z

    return v0
.end method
