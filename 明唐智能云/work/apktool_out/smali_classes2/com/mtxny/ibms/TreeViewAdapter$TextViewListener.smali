.class Lcom/mtxny/ibms/TreeViewAdapter$TextViewListener;
.super Ljava/lang/Object;
.source "TreeViewAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/TreeViewAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TextViewListener"
.end annotation


# instance fields
.field private groupPosition:I

.field private mActivity:Lcom/mtxny/ibms/HomeBottomFragment2;

.field final synthetic this$0:Lcom/mtxny/ibms/TreeViewAdapter;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/TreeViewAdapter;ILcom/mtxny/ibms/HomeBottomFragment2;)V
    .locals 0

    .line 210
    iput-object p1, p0, Lcom/mtxny/ibms/TreeViewAdapter$TextViewListener;->this$0:Lcom/mtxny/ibms/TreeViewAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 211
    iput p2, p0, Lcom/mtxny/ibms/TreeViewAdapter$TextViewListener;->groupPosition:I

    .line 212
    iput-object p3, p0, Lcom/mtxny/ibms/TreeViewAdapter$TextViewListener;->mActivity:Lcom/mtxny/ibms/HomeBottomFragment2;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    return-void
.end method
