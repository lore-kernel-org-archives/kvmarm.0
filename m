Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913719;
	b=IUAbiv/c1eNGkaS3V4f0akZf64zCYgdsSp0btvvVLPJYyu8rzkspAZTYmcUpvUo6bhLr
	 i6DKckAaqVq/qCSrQV3vd9vYsFX3az2LY6X3fRAxCEN7vlp2U9mAAQMoac1NY55yhqFnc
	 839mmhj7T6HbUqFS6A/5lW/zEKy5iADbROHxayZvrHlMjz0FiSrahQ/V+2TGGLxN92/ie
	 /EQER9vQBqa9KTdD4CupZyOcHxwCCOPLGvF2hew4RJN0yO14MUGyv6pI0dQ3xNduIvEMt
	 qMhxoXaw2BFEDOa4s5oX+9PoVaGFzxoqI18ZiNOIbb/h/5Tc30RtI6BNWl+zadjS00A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913719;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=C4h7pUf9LX3sfQ0LsoegjE9+pX9neZwP2J6Ux0nGQsA=;
	b=1mJmTXFDSicpldDyjxIPFXk5fBM/q+Kr1DXvjb+RJAwPV/CmQdDnwWH25XEHK8c8zhcf
	 8QlG8g35uNLngo7y3/+Tse4YmMc0x02I2V1rg64VLeR2jTYYgOBKK40dns84JLQY+5BfK
	 HIzh9W6VXcTMvGvTALY7PRLuLdjlcOZsky0fmbaqENn6R29EEoWrbMzifNtBVFs4af9Ey
	 baAk2WOnaN942Rm+Rek/prAFb0DQkBkc+p/yodn8NWSo6hgdNwpKbqzbtZg1Lgs7soLyr
	 N0on0WZ93dBQFn9IJzAExDuhuZm0HC1vInTobAVLKUdjCWrIBgH9iirkfBRzn5esi0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="U/5RE+wV";
	arc=none smtp.remote-ip=91.218.175.163
Received: from mta0.migadu.com (out-163.mta0.migadu.com [91.218.175.163])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D3E606A32D
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 14:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D3E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U/5RE+wV
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=GbDWi8JKBq5RYtueLBQUFn9b6sEoXzjcnItEnQdzoUU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796913716; v=1; x=1797518516;
 b=U/5RE+wVJZn9JEAM+VIrCLadX1Zh7ER7wnrQEZJqMMPM0fyeIBDOeNcLlOlkk31PzdAnkTri
 gGbZJy85pO5aQV8OAUB/4PMeor+p7EQd7t3ZV/y95ygR/TNJUjx1qmEAbsE1f+dkMsjLXYQUvqF
 Ovp57IOYjlX1rEsHh+OtyUIw=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 35ee7b223c262e06;
	Thu, 10 Dec 2026 14:41:56 +0000
X-Mizu-Trace-ID: 35ee7b223c262e06
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Kajetan Puchalski <kajetan.puchalski@arm.com>,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH] KVM: arm64: nv: Return 1 for every stage-2 walk fault the guest causes
Date: Thu, 10 Dec 2026 14:41:52 +0000
Message-ID: <20261210144152.3588019-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

KVM's walk of an L1 guest's stage-2 tables returns 1 for a fault. An
invalid VTCR_EL2.SL0, an out of range T0SZ and a descriptor that KVM
can't read return -EFAULT instead. For those, KVM never retires an
AT S12E{0,1}{R,W}, so the guest executes it forever, and on an L2 abort
KVM injects a fault into L1 and then returns -EFAULT from KVM_RUN. KVM
also WARNs each time check_base_s2_limits() fails, and the T0SZ range
check leaves the syndrome at 0, an Address size fault.

Return 1 for all three and drop the WARN. Set a stage-2 level 0
Translation fault for an invalid SL0 (AArch64_S2InvalidSL(),
AArch64_S2InconsistentSL()) and for an out of range T0SZ, which KVM
doesn't clamp (AArch64_S2TxSZFaults()). A failed descriptor read keeps
its external abort syndrome, as a failed descriptor update does.

Fixes: 61e30b9eef7ff ("KVM: arm64: nv: Implement nested Stage-2 page table walk logic")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---

Notes:
    Lorenzo hit the WARN from an L1 guest and asked for its fix to be
    sent ahead of the rest of the series [1]. I've squashed it with
    the two patches that followed it, since all three fix the same
    bug. The remaining fixes from that series will follow as their own
    series.
    
    Tested on QEMU: npVM and pVM boots. With kvm-arm.mode=nested,
    AT S12E1R with an invalid VTCR_EL2.SL0 reports the fault in PAR_EL1,
    and an L2 load through a stage-2 table that KVM can't read no longer
    fails KVM_RUN.
    
    Based on Linux 7.4-rc3 (aebb727447640).
    
    [1] https://lore.kernel.org/all/axlmAlb8ILqZKDph@gremlin/

 arch/arm64/kvm/nested.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 4d83281a7a28b..5c3c9e9d19c66 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -286,13 +286,10 @@ static int walk_nested_s2_pgd(struct kvm_vcpu *vcpu, phys_addr_t ipa,
 
 	stride = wi->pgshift - 3;
 	input_size = get_ia_size(wi);
-	if (input_size > 48 || input_size < 25)
-		return -EFAULT;
-
-	ret = check_base_s2_limits(vcpu, wi, level, input_size, stride);
-	if (WARN_ON(ret)) {
+	if (input_size > 48 || input_size < 25 ||
+	    check_base_s2_limits(vcpu, wi, level, input_size, stride)) {
 		out->esr = compute_fsc(0, ESR_ELx_FSC_FAULT);
-		return ret;
+		return 1;
 	}
 
 	base_lower_bound = 3 + input_size - ((3 - level) * stride +
@@ -318,7 +315,7 @@ static int walk_nested_s2_pgd(struct kvm_vcpu *vcpu, phys_addr_t ipa,
 		ret = read_guest_s2_desc(vcpu, paddr, &desc, wi);
 		if (ret < 0) {
 			out->esr = ESR_ELx_FSC_SEA_TTW(level);
-			return ret;
+			return 1;
 		}
 
 		new_desc = desc;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

