.class public Lc/t/m/g/u6$b;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/u6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# static fields
.field public static final i:Lc/t/m/g/u6$b;


# instance fields
.field public final a:I

.field public final b:[B

.field public final c:Ljava/lang/String;

.field public final d:Z

.field public final e:Ljava/lang/Object;

.field public f:I

.field public g:Ljava/lang/String;

.field public h:J


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lc/t/m/g/u6$b;

    invoke-direct {v0}, Lc/t/m/g/u6$b;-><init>()V

    sput-object v0, Lc/t/m/g/u6$b;->i:Lc/t/m/g/u6$b;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lc/t/m/g/u6$b;->f:I

    const/4 v0, 0x0

    .line 9
    iput v0, p0, Lc/t/m/g/u6$b;->a:I

    const/4 v1, 0x0

    .line 10
    iput-object v1, p0, Lc/t/m/g/u6$b;->b:[B

    .line 11
    iput-object v1, p0, Lc/t/m/g/u6$b;->c:Ljava/lang/String;

    .line 12
    iput-object v1, p0, Lc/t/m/g/u6$b;->e:Ljava/lang/Object;

    .line 13
    iput-boolean v0, p0, Lc/t/m/g/u6$b;->d:Z

    return-void
.end method

.method public constructor <init>(I[BLjava/lang/String;Ljava/lang/Object;Z)V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 15
    iput v0, p0, Lc/t/m/g/u6$b;->f:I

    .line 31
    iput p1, p0, Lc/t/m/g/u6$b;->a:I

    .line 32
    iput-object p2, p0, Lc/t/m/g/u6$b;->b:[B

    .line 33
    iput-object p3, p0, Lc/t/m/g/u6$b;->c:Ljava/lang/String;

    .line 34
    iput-object p4, p0, Lc/t/m/g/u6$b;->e:Ljava/lang/Object;

    .line 35
    iput-boolean p5, p0, Lc/t/m/g/u6$b;->d:Z

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/u6$b;)[B
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/u6$b;->b:[B

    return-object p0
.end method

.method public static synthetic b(Lc/t/m/g/u6$b;)I
    .locals 0

    .line 1
    iget p0, p0, Lc/t/m/g/u6$b;->a:I

    return p0
.end method

.method public static synthetic c(Lc/t/m/g/u6$b;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/u6$b;->c:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic d(Lc/t/m/g/u6$b;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lc/t/m/g/u6$b;->d:Z

    return p0
.end method

.method public static synthetic e(Lc/t/m/g/u6$b;)I
    .locals 0

    .line 1
    iget p0, p0, Lc/t/m/g/u6$b;->f:I

    return p0
.end method

.method public static synthetic f(Lc/t/m/g/u6$b;)I
    .locals 2

    .line 1
    iget v0, p0, Lc/t/m/g/u6$b;->f:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lc/t/m/g/u6$b;->f:I

    return v0
.end method
