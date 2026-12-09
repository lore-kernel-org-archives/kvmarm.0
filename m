Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837261;
	b=Ou0Oo4zf31J1DeDcemxssDJgvw6KEofHDfwEZaeyo4IByXovRep3Y44tWa6/Q1BKGszs
	 NFhluzS5XO+uMyYgggjL5YaYaFiTYzBw6zB1jpbqx4uF8RmYCJ/PFu3Dwf5+sA/HPC/nQ
	 ez6ICaF+Ie6gSgQaLxqyeXewixoVNo/pauzQb6XgN/d9wO1E2kJuQiqQGev3g9dDREpLT
	 cqkPUwtd4vDjqCLES7uEGhf+nW5MVgJhXanrsgmou4Gl+YUeTgNa4neS+iBFmGqMVCNSd
	 4YV/6LCee6HLw1jqp/5/nHBKw58tSjvmdP5hHf+AZAex63I0nQ3nP2cWrIUb8zKut2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837261;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=e++FZDFVrESYE5EBOhZuhZeRwsZQ+JtKdXjjpHL8+V8=;
	b=ud3V+6lI3hRvzejSrW+uICzTJqQVLhqnOOdaDBIFuh3X6GrWmgAtGkwnQLyOv6kfyTIN
	 PD4PoIjOYDgl5g1WjarxtU5n6zm8K3jvCn1bS29tgeqOPd0jiBCac5wK0lcAe+wqLbLvh
	 ao5WaHavTXajHeuP/QXURaNVB0igAwxHM5PmUz+vrrUkhKUKdzRAnGIwUw8iW527gvygf
	 g51NYldJJnYGRILx8kAQz3KV2LfjbOTcFGAVbJVa3kaAYABFzOSVMmPjsMasb5zleby4o
	 H3rRzEQNmCApY+YTqcfltDhuUrL+JWAuFgM0vYWhNstxmztIqpV5VoAJEQbsLUuDqrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uyzrR4mt;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6FCB606A32F
	for <kvmarm@lists.linux.dev>; Wed,  9 Dec 2026 17:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6FCB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uyzrR4mt
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EA7681476;
	Wed,  9 Dec 2026 09:27:35 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 630093F632;
	Wed,  9 Dec 2026 09:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796837258; bh=26IumNiBz5w5FwGa0cnZd5ONhBjxNGVgb91RpHLeAAw=;
	h=From:To:Cc:Subject:Date:From;
	b=uyzrR4mt+fyXeqns+qpyercH+83Cbgx57EBn/1x6/opUMSRfbPionK9P7qBJ5cGYV
	 pNhrFvQwm3U7DV7K2olAP2vrtwZwFN0klsfrH1KMZ4kjghFJXNHYThmOWSGv5LilCD
	 vnMD+HI/nRnefJpaTk/+LsnFvmacGz3ylFrk+NHk=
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
	Mark Rutland <mark.rutland@arm.com>
Cc: Leonardo Bras <leo.bras@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: [RFC PATCH 1/1] KVM: arm64: nv: TLBI shadow stage2 after write-protection
Date: Wed,  9 Dec 2026 17:27:18 +0000
Message-ID: <20261209172720.3677984-2-leo.bras@arm.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1377; i=leo.bras@arm.com; h=from:subject; bh=26IumNiBz5w5FwGa0cnZd5ONhBjxNGVgb91RpHLeAAw=; b=owGbwMvMwCX2pizjszvTwvWMp9WSGLIl+0utXsoYRnkuDfl9JHaClv6MZLtN3c9Xv86K/Z37i kdhwgbljlIWBjEuBlkxRRbZR/NX8XyfknHkyo8FMHNYmUCGMHBxCsBEpqQwMuyT2i73jM/nN+Pj t8UPw46qqR9wPX6AWS2Xb28Wa7a0bTrD/+hfj87aX3O7U1iTOnN7gfQhAe3Goy3vsx5+nnnr+7M pqnwA
X-Developer-Key: i=leo.bras@arm.com; a=openpgp; fpr=36E6C95AE0F111CC5B6F4D2E688C33F8A0C5B0C5
Content-Transfer-Encoding: 8bit

When dirty-tracking is enabled for an L1 guest, write-protection routines
call kvm_nested_s2_wp() to make every shadow Stage-2 entry read-only as
well. That forces a nested guest to fault on writes, allowing the host
to mark dirty the corresponding L1 page.

However, another CPU running a nested vCPU may retain a writable shadow
Stage-2 translation in its TLB, allowing writes to L1 memory to escape
dirty tracking.

Fix that by issuing a TLBI for each shadow Stage-2 VMID after
write-protecting its mappings, ensuring no CPU retains stale writable TLB
entries.

Fixes: ec14c272408a ("KVM: arm64: nv: Unmap/flush shadow stage 2 page tables")
Signed-off-by: Leonardo Bras <leo.bras@arm.com>
---
 arch/arm64/kvm/nested.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 78d5b18dbd2d..14f774075f2f 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -1377,12 +1377,14 @@ void kvm_nested_s2_wp(struct kvm *kvm)
 		return;
 
 	for (i = 0; i < kvm->arch.nested_mmus_size; i++) {
 		struct kvm_s2_mmu *mmu = kvm->arch.nested_mmus[i];
 
-		if (kvm_s2_mmu_valid(mmu))
+		if (kvm_s2_mmu_valid(mmu)) {
 			kvm_stage2_wp_range(mmu, 0, kvm_phys_size(mmu));
+			__kvm_tlb_flush_vmid(mmu);
+		}
 	}
 
 	kvm_invalidate_vncr_ipa_all(kvm);
 }
 
-- 
2.56.1

