.class public Lcom/mtxny/ibms/Fruit;
.super Ljava/lang/Object;
.source "Fruit.java"


# instance fields
.field namecolor:I

.field namerepair:Ljava/lang/String;

.field nametext:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput p1, p0, Lcom/mtxny/ibms/Fruit;->namecolor:I

    .line 10
    iput-object p2, p0, Lcom/mtxny/ibms/Fruit;->nametext:Ljava/lang/String;

    .line 11
    iput-object p3, p0, Lcom/mtxny/ibms/Fruit;->namerepair:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getNamecolor()I
    .locals 1

    .line 15
    iget v0, p0, Lcom/mtxny/ibms/Fruit;->namecolor:I

    return v0
.end method

.method public getNamerepair()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/mtxny/ibms/Fruit;->namerepair:Ljava/lang/String;

    return-object v0
.end method

.method public getNametext()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/mtxny/ibms/Fruit;->nametext:Ljava/lang/String;

    return-object v0
.end method
