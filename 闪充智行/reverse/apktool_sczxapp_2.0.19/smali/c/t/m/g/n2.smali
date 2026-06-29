.class public Lc/t/m/g/n2;
.super Lc/t/m/g/j2;
.source "TML"


# instance fields
.field public final a:I

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/t/m/g/j2;-><init>()V

    .line 2
    iput p1, p0, Lc/t/m/g/n2;->a:I

    .line 3
    iput-object p2, p0, Lc/t/m/g/n2;->b:Ljava/lang/String;

    .line 4
    iput-object p3, p0, Lc/t/m/g/n2;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    const/16 v0, 0x2717

    return v0
.end method

.method public b()I
    .locals 1

    .line 1
    iget v0, p0, Lc/t/m/g/n2;->a:I

    return v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/n2;->b:Ljava/lang/String;

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/n2;->c:Ljava/lang/String;

    return-object v0
.end method
