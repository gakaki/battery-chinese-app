.class public Lc/t/m/g/u5;
.super Lc/t/m/g/x1;
.source "TML"


# static fields
.field public static volatile d:Ljava/lang/String;

.field public static volatile e:Ljava/lang/String;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lc/t/m/g/x1$a;

.field public final c:Lc/t/m/g/x1$b;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/t/m/g/x1;-><init>()V

    .line 2
    iput-object p1, p0, Lc/t/m/g/u5;->a:Landroid/content/Context;

    .line 4
    new-instance p1, Lc/t/m/g/u5$a;

    invoke-direct {p1, p0}, Lc/t/m/g/u5$a;-><init>(Lc/t/m/g/u5;)V

    iput-object p1, p0, Lc/t/m/g/u5;->b:Lc/t/m/g/x1$a;

    .line 42
    new-instance p1, Lc/t/m/g/u5$b;

    invoke-direct {p1, p0}, Lc/t/m/g/u5$b;-><init>(Lc/t/m/g/u5;)V

    iput-object p1, p0, Lc/t/m/g/u5;->c:Lc/t/m/g/x1$b;

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/u5;)Landroid/content/Context;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/u5;->a:Landroid/content/Context;

    return-object p0
.end method

.method public static a(Ljava/lang/String;)V
    .locals 0

    .line 3
    sput-object p0, Lc/t/m/g/u5;->e:Ljava/lang/String;

    return-void
.end method

.method public static b(Ljava/lang/String;)V
    .locals 0

    .line 2
    sput-object p0, Lc/t/m/g/u5;->d:Ljava/lang/String;

    return-void
.end method

.method public static d()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/u5;->e:Ljava/lang/String;

    return-object v0
.end method

.method public static e()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/u5;->d:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public a()Landroid/content/Context;
    .locals 1

    .line 2
    iget-object v0, p0, Lc/t/m/g/u5;->a:Landroid/content/Context;

    return-object v0
.end method

.method public b()Lc/t/m/g/x1$a;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/u5;->b:Lc/t/m/g/x1$a;

    return-object v0
.end method

.method public c()Lc/t/m/g/x1$b;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/u5;->c:Lc/t/m/g/x1$b;

    return-object v0
.end method
