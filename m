Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748757;
	b=imHM0S5qpkJKxhNCdu8xfM+6ynmRrTkBqo6E2s9smQrqNniE6scfrFZTf8wlVBujl+0Z
	 W9/6rcgkD/cVNjlzvwZuSjq57nbLgvlSXi7xHAAcGuk6zDvtcuSaPV445CQu0oBi0v2v8
	 ynxEByRWk/uYDVb1AwlyI6VOFEWGReQrBnSqzgoFBJmg3OS1vF8n+RyBxXUGtkznnhg7R
	 OoDtzKuSrttFaL0Kd6N/m8EKKjWVVcziOQUzvDXkeSk647OO31fr98hgh2n1cXl5H2Idq
	 0w0IE4mZOUi8MYosXKVt0QGvfH2xfz5GUqBOOZ5jAMCcTheFv6+lovFs4Cn/vbl0C7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748757;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=o64KnvodOpK5AYVD946wIRQKz2hahqLdLGmhRmmfBH8=;
	b=urFSSjjFVRxwSmSldS4hRg/9hT9b5psNJE21tzfB6dhG+Zb3Q0Jn5VyjUhrHlsqkl/My
	 32u2Mzl2BcuuYP/fbks2QcHWrZieMVhY5elmhAbV93QKGrr8t5Zp/B9+I3PcacaSed7wL
	 pqFN5Fso2biTOEh1Q4I4INodf9yRWhXBYMPlkj6UTlcCLDHyJ7om6VTdMsp1wivbQph0H
	 u196Sz94PByxS4MQI8/lGR34jDNAcp+cAh3nI8EGzDnMrF9TsH9pFXhuBxOIEzBoCe0YH
	 NYGSJcuknYLRe0vGbc6O+lQGkWYsFnYZERNp1ljfwWX4aMYsQ5umUOPd5CqL+MgOeng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ExmG0AaL;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4743C606A682
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 16:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4743C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ExmG0AaL
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F125C1477;
	Tue,  8 Dec 2026 08:52:32 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9D49E3F86F;
	Tue,  8 Dec 2026 08:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796748755; bh=7NQBipGrD3e+xLqlp016hOq2vofuIaYF9XieEAHnS3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ExmG0AaL96hrLokinF6UvXVw9JqH22Pf+JbtLxo71ndc8ZDGFR32EW2egvEuEk8/a
	 kPNTRmTJ0YiQxPwYgbS654Wxs44ng3Ve8bVwBTmIjPWlVtBhFTs8YDpS4bGcN5MSNX
	 dALl3bK8hgddIyyLlrTh6fDOicUrejUUezTeJvJs=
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
Subject: [PATCH v5 1/3] KVM: arm64: Avoid re-testing walk_continue
Date: Tue,  8 Dec 2026 16:50:43 +0000
Message-ID: <20261208165047.3499840-3-leo.bras@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1652; i=leo.bras@arm.com; h=from:subject; bh=7NQBipGrD3e+xLqlp016hOq2vofuIaYF9XieEAHnS3g=; b=owGbwMvMwCX2pizjszvTwvWMp9WSGLIlTJO/X9mn1/s8K41XQ0YgV0BmermOxtbU1dt+WLwTv iXVae/fUcrCIMbFICumyCL7aP4qnu9TMo5c+bEAZg4rE8gQBi5OAZhIxASGv2JHK14VvBQQ+S69 +uqZHTcOrPvsUxdycO8yL64Ij7LJzcsY/uf5SmRxrmm593/SGumspbOWBjyx2P/Btkrz4SyuHi2 /y/wA
X-Developer-Key: i=leo.bras@arm.com; a=openpgp; fpr=36E6C95AE0F111CC5B6F4D2E688C33F8A0C5B0C5
Content-Transfer-Encoding: 8bit

__kvm_pgtable_visit() performs a bunch of calls to
kvm_pgtable_walk_continue() to find out whether the walk can continue
further, and if not, 'goto out', which retests the possibility of
continuing the walk before exiting.

Given that it's testing the same ret variable again, there is no reason
the result of kvm_pgtable_walk_continue() would have changed since the
previous check. So turn this goto into an early return, simplifying the
code and paving the way for further rework.

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Leonardo Bras <leo.bras@arm.com>
---
 arch/arm64/kvm/hyp/pgtable.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 94a59f29a20a..b3150e3f1122 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -189,22 +189,22 @@ static inline int __kvm_pgtable_visit(struct kvm_pgtable_walk_data *data,
 		ctx.old = READ_ONCE(*ptep);
 		table = kvm_pte_table(ctx.old, level);
 	}
 
 	if (!kvm_pgtable_walk_continue(data->walker, ret))
-		goto out;
+		return ret;
 
 	if (!table) {
 		data->addr = ALIGN_DOWN(data->addr, kvm_granule_size(level));
 		data->addr += kvm_granule_size(level);
 		goto out;
 	}
 
 	childp = (kvm_pteref_t)kvm_pte_follow(ctx.old, mm_ops);
 	ret = __kvm_pgtable_walk(data, mm_ops, childp, level + 1);
 	if (!kvm_pgtable_walk_continue(data->walker, ret))
-		goto out;
+		return ret;
 
 	if (ctx.flags & KVM_PGTABLE_WALK_TABLE_POST)
 		ret = kvm_pgtable_visitor_cb(data, &ctx, KVM_PGTABLE_WALK_TABLE_POST);
 
 out:
-- 
2.56.1

