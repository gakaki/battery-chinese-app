.class public Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;
.super Ljava/lang/Object;
.source "IconTreeItemHolder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IconTreeItem"
.end annotation


# instance fields
.field public icon:I

.field public obj:Ljava/lang/Object;

.field public text:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput p1, p0, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->icon:I

    .line 71
    iput-object p2, p0, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->text:Ljava/lang/String;

    .line 72
    iput-object p3, p0, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->obj:Ljava/lang/Object;

    return-void
.end method
