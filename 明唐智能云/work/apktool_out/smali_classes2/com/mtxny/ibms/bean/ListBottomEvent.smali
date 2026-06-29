.class public Lcom/mtxny/ibms/bean/ListBottomEvent;
.super Ljava/lang/Object;
.source "ListBottomEvent.java"


# instance fields
.field private curPosition:I

.field private keyword:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCurPosition()I
    .locals 1

    .line 11
    iget v0, p0, Lcom/mtxny/ibms/bean/ListBottomEvent;->curPosition:I

    return v0
.end method

.method public getKeyword()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ListBottomEvent;->keyword:Ljava/lang/String;

    return-object v0
.end method

.method public setCurPosition(I)V
    .locals 0

    .line 15
    iput p1, p0, Lcom/mtxny/ibms/bean/ListBottomEvent;->curPosition:I

    return-void
.end method

.method public setKeyword(Ljava/lang/String;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ListBottomEvent;->keyword:Ljava/lang/String;

    return-void
.end method
