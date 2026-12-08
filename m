Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748760;
	b=D8z7ayvZfOzVzr+shyc1pwsXhYxtnnheXl6MsmBSBbAJVSxfqo3rXxE2qWpX8/pp+oL3
	 tkpHTfFgcwApb/7LsBpbXI7uSuwT8ZNZ4qxuQe4gbCfF4bNbuvXTFHz9DIWYKuf332uDf
	 1Fob5bItM2+19YG5dNglo8m9zpTabkZ8EnINhSgnpEwjbs9t/u09yn1jjtUkcaEalYAYk
	 geM5qwMm3O6gDfP9so2PL+sDoK4nkqbkQlb3BpxJF00lKtgnlhmHU1eKrVjBJ4ZEvwdkX
	 an+6RLJXTLf9hcrexxjC44i+RdzCggJicolC6LNmWq67kYw5Bh0QE4kDn40LJoGcKmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748760;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=ZitQIVuvCMWkDCk+01/ynTB+nvcALXjlIM3LzTdIZ18=;
	b=kkvwgNaI/ht3mupj95syzmNmCD84Ve/ATpSBZmEFMcOAraYOotKex8nPstKp+EWpTpSE
	 6khn/BP14BUYLIikU4N8hn4xpzgjf3pcQKs2cIknAlBAEPQNfhGEB6KJU5WphEEvSMbwl
	 MFhpS4AQI+uWX8IIpIKYKKOMxMLhfFJ1RNoiEBd73E78BzsnIauFDPGu6SVfVejbdOAe4
	 LcQwt/5cJXeWyCio0ngbuf+9yncgt1mkilrUsSnakDl7CQ80SwY1bDFiSmG/1RmXa7M4B
	 6+OpS4NsifIQukEISQxX0YWDLk72C+6i+26yt0s8cJ7pcZCBRo3qT2LrrvAcQ7bmjlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Rd6JrODX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5094606A335
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 16:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5094606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Rd6JrODX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6C712165C;
	Tue,  8 Dec 2026 08:52:35 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 159BA3F86F;
	Tue,  8 Dec 2026 08:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796748758; bh=mzlWmZ9Ad2n+wgM6YYp2HM54d40jARXkt/N4AB4IVYI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Rd6JrODXMSXhQ/13izBBNRfIn5D+V6Kn0Pk6Vs1R8L8hO3mGPamvfIv8tHQZOcvYZ
	 eCUbvjkttUBZSVTHOEAT7dKZoLVFVQNi7eUT0uS85fquFdzx7N4tToDRJmKb2CPPr1
	 /ptIXetkKhfvty6loquWLA2+oXhT6TQRloOSwuS8=
From: Leonardo Bras <leo.bras@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Leonardo Bras <leo.bras@arm.com>,
	Xuheng Li <xuheng@cs.columbia.edu>
Cc: linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: [PATCH v5 2/3] KVM: arm64: Add support skipping last levels on a table walk
Date: Tue,  8 Dec 2026 16:50:44 +0000
Message-ID: <20261208165047.3499840-4-leo.bras@arm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208165047.3499840-2-leo.bras@arm.com>
References: <20261208165047.3499840-2-leo.bras@arm.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3909; i=leo.bras@arm.com; h=from:subject; bh=mzlWmZ9Ad2n+wgM6YYp2HM54d40jARXkt/N4AB4IVYI=; b=kA0DAAoW7HZo80cCoa8ByyZiAGsYNWOh77UDqR/moYSG9z3YjkyeHzlqQDEki3otvcRbu1W0P 4h1BAAWCgAdFiEEHeKfqgz3lGjE1Pig7HZo80cCoa8FAmsYNWMACgkQ7HZo80cCoa8qwwEAr5CS hxK0iA/xaw6FCIVM+GQOxYoHoCtL2SykwlyZOrYBAI+XS1HhFt4sLc+7HOAH/YZuBNXALrRWYnz r+iXtxEsI
X-Developer-Key: i=leo.bras@arm.com; a=openpgp; fpr=36E6C95AE0F111CC5B6F4D2E688C33F8A0C5B0C5
Content-Transfer-Encoding: 8bit

Add a new field to the walk flags that represents the number of levels to
skip from the last one.

Being able to skip levels substantially decreases the runtime of a
pagetable walk when the callback function does nothing on that level.

Signed-off-by: Leonardo Bras <leo.bras@arm.com>
---
 arch/arm64/include/asm/kvm_pgtable.h |  3 +++
 arch/arm64/kvm/hyp/pgtable.c         | 19 ++++++++++++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_pgtable.h b/arch/arm64/include/asm/kvm_pgtable.h
index 6d6ed8596847..6b10c0f5505b 100644
--- a/arch/arm64/include/asm/kvm_pgtable.h
+++ b/arch/arm64/include/asm/kvm_pgtable.h
@@ -324,19 +324,22 @@ typedef bool (*kvm_pgtable_force_pte_cb_t)(u64 addr, u64 end,
  *					without Break-before-make's
  *					TLB invalidation.
  * @KVM_PGTABLE_WALK_SKIP_CMO:		Visit and update table entries
  *					without Cache maintenance
  *					operations required.
+ * @KVM_PGTABLE_WALK_SKIP_LAST_LEVELS:	Specify how many of the last levels
+ * 					should be skipped on a pgtable walk.
  */
 enum kvm_pgtable_walk_flags {
 	KVM_PGTABLE_WALK_LEAF			= BIT(0),
 	KVM_PGTABLE_WALK_TABLE_PRE		= BIT(1),
 	KVM_PGTABLE_WALK_TABLE_POST		= BIT(2),
 	KVM_PGTABLE_WALK_SHARED			= BIT(3),
 	KVM_PGTABLE_WALK_IGNORE_EAGAIN		= BIT(4),
 	KVM_PGTABLE_WALK_SKIP_BBM_TLBI		= BIT(5),
 	KVM_PGTABLE_WALK_SKIP_CMO		= BIT(6),
+	KVM_PGTABLE_WALK_SKIP_LAST_LEVELS	= GENMASK(9, 7),
 };
 
 struct kvm_pgtable_visit_ctx {
 	kvm_pte_t				*ptep;
 	kvm_pte_t				old;
diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index b3150e3f1122..f87006eb903f 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -143,10 +143,20 @@ static bool kvm_pgtable_walk_continue(const struct kvm_pgtable_walker *walker,
 		return walker->flags & KVM_PGTABLE_WALK_IGNORE_EAGAIN;
 
 	return !r;
 }
 
+static bool kvm_pgtable_skip_level(s8 level, enum kvm_pgtable_walk_flags flags)
+{
+	u8 skip = FIELD_GET(KVM_PGTABLE_WALK_SKIP_LAST_LEVELS, flags);
+
+	BUILD_BUG_ON(!FIELD_FIT(KVM_PGTABLE_WALK_SKIP_LAST_LEVELS,
+				KVM_PGTABLE_LAST_LEVEL - KVM_PGTABLE_FIRST_LEVEL));
+
+	return unlikely(level > KVM_PGTABLE_LAST_LEVEL - skip);
+}
+
 static int __kvm_pgtable_walk(struct kvm_pgtable_walk_data *data,
 			      struct kvm_pgtable_mm_ops *mm_ops, kvm_pteref_t pgtable, s8 level);
 
 static inline int __kvm_pgtable_visit(struct kvm_pgtable_walk_data *data,
 				      struct kvm_pgtable_mm_ops *mm_ops,
@@ -191,25 +201,25 @@ static inline int __kvm_pgtable_visit(struct kvm_pgtable_walk_data *data,
 	}
 
 	if (!kvm_pgtable_walk_continue(data->walker, ret))
 		return ret;
 
-	if (!table) {
+	if (!table || kvm_pgtable_skip_level(level + 1, ctx.flags)) {
 		data->addr = ALIGN_DOWN(data->addr, kvm_granule_size(level));
 		data->addr += kvm_granule_size(level);
 		goto out;
 	}
 
 	childp = (kvm_pteref_t)kvm_pte_follow(ctx.old, mm_ops);
 	ret = __kvm_pgtable_walk(data, mm_ops, childp, level + 1);
 	if (!kvm_pgtable_walk_continue(data->walker, ret))
 		return ret;
 
-	if (ctx.flags & KVM_PGTABLE_WALK_TABLE_POST)
+out:
+	if (table && ctx.flags & KVM_PGTABLE_WALK_TABLE_POST)
 		ret = kvm_pgtable_visitor_cb(data, &ctx, KVM_PGTABLE_WALK_TABLE_POST);
 
-out:
 	if (kvm_pgtable_walk_continue(data->walker, ret))
 		return 0;
 
 	return ret;
 }
@@ -248,10 +258,13 @@ static int _kvm_pgtable_walk(struct kvm_pgtable *pgt, struct kvm_pgtable_walk_da
 		return -ERANGE;
 
 	if (!pgt->pgd)
 		return -EINVAL;
 
+	if (kvm_pgtable_skip_level(pgt->start_level, data->walker->flags))
+		return 0;
+
 	for (idx = kvm_pgd_page_idx(pgt, data->addr); data->addr < data->end; ++idx) {
 		kvm_pteref_t pteref = &pgt->pgd[idx * PTRS_PER_PTE];
 
 		ret = __kvm_pgtable_walk(data, pgt->mm_ops, pteref, pgt->start_level);
 		if (ret)
-- 
2.56.1

