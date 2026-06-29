.class public Lc/t/m/g/a;
.super Ljava/lang/Object;
.source "TML"


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const-string v0, ""

    iput-object v0, p0, Lc/t/m/g/a;->a:Ljava/lang/String;

    .line 6
    iput-object v0, p0, Lc/t/m/g/a;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/a;->b:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    .line 2
    iput-object p1, p0, Lc/t/m/g/a;->b:Ljava/lang/String;

    return-void
.end method

.method public b(Ljava/lang/String;)Lc/t/m/g/a;
    .locals 0

    .line 2
    iput-object p1, p0, Lc/t/m/g/a;->a:Ljava/lang/String;

    return-object p0
.end method

.method public b()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/a;->a:Ljava/lang/String;

    return-object v0
.end method
