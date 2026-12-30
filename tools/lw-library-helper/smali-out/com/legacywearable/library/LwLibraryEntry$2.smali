.class Lcom/legacywearable/library/LwLibraryEntry$2;
.super Ljava/lang/Object;
.source "LwLibraryEntry.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/legacywearable/library/LwLibraryEntry;->makeEntryRow(Landroid/content/Context;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 143
    iput-object p1, p0, Lcom/legacywearable/library/LwLibraryEntry$2;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 145
    iget-object p1, p0, Lcom/legacywearable/library/LwLibraryEntry$2;->val$context:Landroid/content/Context;

    const-string v0, "all"

    invoke-static {p1, v0}, Lcom/legacywearable/library/LwLibraryEntry;->open(Landroid/content/Context;Ljava/lang/String;)V

    .line 146
    return-void
.end method
