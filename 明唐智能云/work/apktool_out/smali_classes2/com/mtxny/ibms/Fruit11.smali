.class public Lcom/mtxny/ibms/Fruit11;
.super Ljava/lang/Object;
.source "Fruit11.java"


# instance fields
.field text1:Ljava/lang/String;

.field text2:Ljava/lang/String;

.field text3:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lcom/mtxny/ibms/Fruit11;->text1:Ljava/lang/String;

    .line 10
    iput-object p2, p0, Lcom/mtxny/ibms/Fruit11;->text2:Ljava/lang/String;

    .line 11
    iput-object p3, p0, Lcom/mtxny/ibms/Fruit11;->text3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public gettext1()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/mtxny/ibms/Fruit11;->text1:Ljava/lang/String;

    return-object v0
.end method

.method public gettext2()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/mtxny/ibms/Fruit11;->text2:Ljava/lang/String;

    return-object v0
.end method

.method public gettext3()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/mtxny/ibms/Fruit11;->text3:Ljava/lang/String;

    return-object v0
.end method
