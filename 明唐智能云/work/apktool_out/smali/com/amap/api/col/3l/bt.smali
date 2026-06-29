.class public final Lcom/amap/api/col/3l/bt;
.super Ljava/lang/Object;
.source "SiteInfoBean.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:I

.field private e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/amap/api/col/3l/bt;->a:Ljava/lang/String;

    .line 26
    iput-object p2, p0, Lcom/amap/api/col/3l/bt;->b:Ljava/lang/String;

    .line 27
    iput-object p3, p0, Lcom/amap/api/col/3l/bt;->c:Ljava/lang/String;

    const/4 p1, 0x1

    .line 28
    iput p1, p0, Lcom/amap/api/col/3l/bt;->d:I

    .line 29
    iput-object p4, p0, Lcom/amap/api/col/3l/bt;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/amap/api/col/3l/bt;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/amap/api/col/3l/bt;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final c()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/amap/api/col/3l/bt;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final d()I
    .locals 1

    .line 57
    iget v0, p0, Lcom/amap/api/col/3l/bt;->d:I

    return v0
.end method

.method public final e()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/amap/api/col/3l/bt;->e:Ljava/lang/String;

    return-object v0
.end method
