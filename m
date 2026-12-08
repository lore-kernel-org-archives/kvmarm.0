Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748761;
	b=QSDudbda1l099oPiagx4SylQNzDEWgCKeKKQwbtTcaylprELNVVncH16KCA9psdrsb8b
	 99zaVpcAbh/nbiMoCtiG0Yvuk0nH2hldf8wSdKx5Euo6tR4wXo8A51e+1X3KIp+24uaLg
	 nG6lr06ZOH3Y5TebrUUFSY9Oqk7odVCR3JEnouF4LXQcF3vdwXEUZYuMRA6mwx5bLM7jh
	 80tFaM9kv+XvSHv6cWZSlnNzj9OAZcsNdr2XZPyYpep0VwjsKaM4HBhstCHZWfSS+/7bF
	 eT7WGJoInMn2A2Yg77316hluX9+MZzQ4zx6Wh6ObkAaSBHaOVd8/hHosUwFkEKH+4hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748761;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=CQcZW5BHoCa8c3vcJKY1RUYPfAdjAwFsABVoTu9FSmY=;
	b=le963Bg+fqOm4rmlzYovf5c5+ewGdZeLiocMwo7RgNMdcav0SEGL3VvnGghbnYpfI2h6
	 60MDMUvmmTnfSW2Slhl170gOAQ41PgCz9miYgYN4uVJCBIvuRGh7fvtv04aoy9DKqbpQd
	 9u1ACLiPSeBLbcRZOX68bZIm5cdwuZfMs+hZcS96q6zwC7TkXgicwc7cfRhr0TcYI5PEK
	 k3pi2ry9z6oovKx//dfOOIbGXsXMKTJ3OGHAG4sMkSdPQ+k33JiCAREjuQNrnydPDi0pA
	 pjpRiEjIgcsdD0H/Amqt7a/XoIcVYhSX2m3cfgCzgAFBwet247Tg7R8z4ZY71u+wFXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Pjk2q1X4;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5115C606A32D
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 16:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5115C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Pjk2q1X4
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D8D201477;
	Tue,  8 Dec 2026 08:52:37 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 81F263F86F;
	Tue,  8 Dec 2026 08:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796748760; bh=slrkU/Jv4lNsYtaoa4RVo4LqdCA7DlH6qrOwEqa+D38=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Pjk2q1X4357vJFb4Ib8FitZCUyiXS78JrO7tIQoIf6fZVR0M8Om+g3bWQprr1dmVG
	 JLKpG/s6e5HlhAuYk2+0Wf7jb2Ab+gP4lpivih9AImdUS6LWohfDV3PhaQsevpgetj
	 D9vBK4/0nz8bxZ2WJfkU9fZ2MQF/GbzDy/5Q0He8=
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
Subject: [PATCH v5 3/3] KVM: arm64: Make stage2_split_walker() skip unnecessary walks
Date: Tue,  8 Dec 2026 16:50:45 +0000
Message-ID: <20261208165047.3499840-5-leo.bras@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1281; i=leo.bras@arm.com; h=from:subject; bh=slrkU/Jv4lNsYtaoa4RVo4LqdCA7DlH6qrOwEqa+D38=; b=owGbwMvMwCX2pizjszvTwvWMp9WSGLIlTFNsHVyuXOeN3TzldliF5k/ju70ajvorLriKq5yqO X2gXliho5SFQYyLQVZMkUX20fxVPN+nZBy58mMBzBxWJpAhDFycAjARqWyGf1pm+5v2zNc6WFjT XpT6QWujhPZL4RDv3vJprlEz3+1eb87IsGjzUYPumIK6D0znb0sv1kgXfJURGM9V3cO04NvRfQn yTAA=
X-Developer-Key: i=leo.bras@arm.com; a=openpgp; fpr=36E6C95AE0F111CC5B6F4D2E688C33F8A0C5B0C5
Content-Transfer-Encoding: 8bit

Currently, when splitting, all the child nodes will be walked, with the
walker just returning earlier if there is nothing to do. This means all
pagetable entries in the splitting range get a callback from the walker
function, even if it was an KVM_PGTABLE_LAST_LEVEL entry.

Optimize splitting by skipping all KVM_PGTABLE_LAST_LEVEL entries, as they
are already the smallest block size and can't be split any further.

Signed-off-by: Leonardo Bras <leo.bras@arm.com>
---
 arch/arm64/kvm/hyp/pgtable.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index f87006eb903f..bd59445f782f 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -1583,11 +1583,12 @@ static int stage2_split_walker(const struct kvm_pgtable_visit_ctx *ctx,
 int kvm_pgtable_stage2_split(struct kvm_pgtable *pgt, u64 addr, u64 size,
 			     struct kvm_mmu_memory_cache *mc)
 {
 	struct kvm_pgtable_walker walker = {
 		.cb	= stage2_split_walker,
-		.flags	= KVM_PGTABLE_WALK_LEAF,
+		.flags	= KVM_PGTABLE_WALK_LEAF |
+			  FIELD_PREP(KVM_PGTABLE_WALK_SKIP_LAST_LEVELS, 1),
 		.arg	= mc,
 	};
 	int ret;
 
 	ret = kvm_pgtable_walk(pgt, addr, size, &walker);
-- 
2.56.1

