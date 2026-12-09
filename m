Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778402;
	b=pt9dKRWmJNn5p22i29MhGcOIpUyHRW1zuHxSbm3bs08O24t1zUgWJl5/QoQHOSgmT2+N
	 gQ7r9fBTSe54ESkYW4WyRWnWAcCpoTSP5jI9TprC4sjJUq80LNrFyqXx/ZzsPSDHxyNw2
	 7MaKwf/RPj8t+wibtk9ZViYSzsmkj9r/BflNSdZg0uYIZF9yYs/JLzrdsVXtnuL7HMXeb
	 Pamh8ZBsGuzmtuIXhGtTKm+GsCPtiySGNB8BAPMbj2NYGT0pE6QGYnzzoqimtY4ApmXcc
	 bpT4dgQ67+/3CQbSxf/BhGpEMf/OFyFM6HTEsZH4ij3RnWvRsMSATpcTVz66nU7ZXEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778402;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YBwVHQtM6hdJjAK1+w1tmfzuCviELSeUyTO+/q7a33E=;
	b=U1RMVN+xPdxGuUnIFY/jjRxHe7IiicBfUUxEKsUEqIR7Uchaeg7mkq/S4bNvQ4xAkZEO
	 WbaDMY7JwlLw9r6n0JsGgQbU8xNJYluDlmGTeM92JwNqae8wroAormqJmnzl842zmSzap
	 4d50kMIHzqA4ZagwRdctup4zqcEL8vGg+2czVC1icIJ613xuCzpxWWuleJ2e3PWVLMbPL
	 0BZ+S+F9cdUq3uUJ18P0n3J5pT2PcB5ZQr1RlcOQCvz39kTIiY2KaEJm6hO6XkcJCcW+Y
	 RrraVmwe5j/MnmHlJDCPN0TpYs+ZLqkVB4F99kF0ekVsm0/otpehTPq//0BM844jYOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah4lJyZb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFAB606A335;
	Wed,  9 Dec 2026 01:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah4lJyZb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796778401;
	b=QftdMPq7veRZPm8TVy8bc7kBn7gPZeKSu2eexNEOla2KFXBKV/lzKGeIYwFjR9Ko9a3k
	 hSDT0pYnbQ5zI6zu8wwBPvO/RHPZpzgQ+on5nNlVLxy4C90hc3LkZLffiGuqp04Ohm7G0
	 i0h1yKORklk7YNDGyPAR40jK7CfxcMw5OcprCGqNggtXQz9B3f8362VNbQ2lH1LMuBv0M
	 ngZPIqfOxaRJmAgxYY57yeWxezWWQEgQmX0EDdVGoiE+UdSnzF5CWqOo3R/JpNyRRmRLw
	 URPARQQyN2wLhr/aGIqeo31ezMDNgH0dE/Ws2ineSxUoRh/N7z0rJu1ib/0N52lDsSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796778401;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=YBwVHQtM6hdJjAK1+w1tmfzuCviELSeUyTO+/q7a33E=;
	b=y++tUerB9i37RZI89B7nk1CB4g/Z9TVJ7sWwFoY/JYVtPaYY6fRl3AAXe0sNrrI4r/Jf
	 rb1l0UMqa2JSGsMktZ3HHJwuflyOkAEZgLich7GXLG6vUUJRBdjmTlqLJ7UTSTVbJDT+B
	 l16tRwShTWfFisg237sQ0SHwarfOwETUuUqNuojja5+iN6U4qOHfuO7HSR81JmSr4KhHw
	 EhxbVE5eswulS1MpFO6bpOckKOXKL2K9NMp6AfCRLH8wd6W9LJHM21v8TAiZbVO2YiUtz
	 Tmw3XGIVCa/ByOnsthkdFXABgrjS5b4ARW5vM9RD7/F2jN14yVUuXUiu3a2jWaccQZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 96AF51F00936;
	Wed,  9 Dec 2026 01:06:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778401;
	bh=YBwVHQtM6hdJjAK1+w1tmfzuCviELSeUyTO+/q7a33E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ah4lJyZbQq9mKwseMgQrFfq2b8x3192VpwO6+RdVh5vsGnEkOEDaG5oEoFhxvSbo8
	 haZdSik6wy+EG6Qv+/Bfnh1KlFRVEcGklUu/iHt4PJVXOjHjIS0suXPMcWk7kt6ocx
	 KL9E9t8zHBtjiobplU3DMECFoqF9NKu6MZf5Xel+dBqUFN4ZkXk/c5fqp9keQRvkkQ
	 ht+6PhvbV1sfCj9bBYx49kdYd242bUS0c/xbyqN51EFhgprO3ZiUqjF70jS8rLT9MY
	 FgVlFFcOOLXe8IKcUAwYf7CVALARTgNq+XgWsxi5LW9kM25DBw/bGmfeevL/m8HzTr
	 RQx+/n+5ZLkcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1FB2A5165E;
	Wed,  9 Dec 2026 01:06:40 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Date: Wed, 09 Dec 2026 09:06:31 +0800
Subject: [PATCH RESEND v2 1/3] KVM: arm64: Trap RAS error records whenever
 the host has RAS
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-kvmarm-resend-v2-20261208-v2-1-d5668bd97691@qq.com>
References: <20261209-kvmarm-resend-v2-20261208-v2-0-d5668bd97691@qq.com>
In-Reply-To: <20261209-kvmarm-resend-v2-20261208-v2-0-d5668bd97691@qq.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, James Morse <james.morse@arm.com>, 
 Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
 kvmarm@lists.linux.dev, Minhang Zhang <zhangminhang@kylinos.cn>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796778398; l=3529;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=4aMLMdQs1NTtnz9ugJggAXv7/ZWTPMXVcvSvqsecMD0=;
 b=IPnYyCHgDdZ0UBcMIfSY5KM2oUnc2oJ+hy65endjElpMbwY4NwfXPooTRgDylcS39x39E8nff
 TdF2MdG5UQXAMkndDj0Z+Uh6wr7GdKXT3UKZwyQoNioJaCxM0uOcLPY
X-Developer-Key: i=sesame_h@qq.com; a=ed25519;
 pk=3LJtvnpnyAoAfSPUlwnVpl5KvsgRTVX/LO+lD7i9MMU=
X-Endpoint-Received: by B4 Relay for sesame_h@qq.com/20261208-kvmarm-qq
 with auth_id=1795
X-Original-From: Minhang Zhang <sesame_h@qq.com>
Reply-To: sesame_h@qq.com

From: Minhang Zhang <zhangminhang@kylinos.cn>

KVM uses HCR_EL2.TERR to trap guest accesses to the RAS error record
registers and emulate them as RAZ/WI or UNDEF, according to the features
exposed to the guest. However, vcpu_set_hcr() and pkvm_vcpu_reset_hcr()
enable the trap only when cpus_have_final_cap(ARM64_HAS_RAS_EXTN) is true.

That capability is only registered when CONFIG_ARM64_RAS_EXTN is enabled.
On a RAS-capable host built without this option, accesses can reach the
physical error record registers instead of KVM's emulation.

Commit 1fab657cb2a0 ("KVM: arm64: Make ID_AA64PFR0_EL1.RAS writable")
also allows userspace to hide RAS from the guest. Without TERR, accesses
by such a guest are not trapped for access_ras() to inject an UNDEF.

Set HCR_EL2.TERR based on the RAS field in the host's sanitised
ID_AA64PFR0_EL1, independently of CONFIG_ARM64_RAS_EXTN. Do this in both
the host and hyp initialisation paths: in protected mode, hyp rebuilds
HCR_EL2 and does not import TERR from the host. Use hyp's existing copy
of the sanitised ID register for the latter.

Leave the capability check for HCR_EL2.TEA unchanged, as this change only
concerns accesses to the error record registers.

Fixes: 558daf693e0c ("KVM: arm64: Emulate RAS error registers and set HCR_EL2's TERR & TEA")
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/hyp/nvhe/pkvm.c |  8 +++++---
 arch/arm64/kvm/sys_regs.c      | 14 +++++++++++---
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
index 6442200cd40b..3ed8716d9257 100644
--- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
+++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
@@ -52,12 +52,14 @@ static void pkvm_vcpu_reset_hcr(struct kvm_vcpu *vcpu)
 	if (has_hvhe())
 		vcpu->arch.hcr_el2 |= HCR_EL2_E2H;
 
-	if (cpus_have_final_cap(ARM64_HAS_RAS_EXTN)) {
+	if (cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
 		/* route synchronous external abort exceptions to EL2 */
 		vcpu->arch.hcr_el2 |= HCR_EL2_TEA;
-		/* trap error record accesses */
+
+	/* Trap error record accesses whenever the host implements RAS. */
+	if (SYS_FIELD_GET(ID_AA64PFR0_EL1, RAS,
+			  id_aa64pfr0_el1_sys_val) != ID_AA64PFR0_EL1_RAS_NI)
 		vcpu->arch.hcr_el2 |= HCR_EL2_TERR;
-	}
 
 	if (cpus_have_final_cap(ARM64_HAS_STAGE2_FWB))
 		vcpu->arch.hcr_el2 |= HCR_EL2_FWB;
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5555e17a7710..3eb872c11428 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -5831,12 +5831,20 @@ static void vcpu_set_hcr(struct kvm_vcpu *vcpu)
 
 	if (has_vhe() || has_hvhe())
 		vcpu->arch.hcr_el2 |= HCR_EL2_E2H;
-	if (cpus_have_final_cap(ARM64_HAS_RAS_EXTN)) {
+	if (cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
 		/* route synchronous external abort exceptions to EL2 */
 		vcpu->arch.hcr_el2 |= HCR_EL2_TEA;
-		/* trap error record accesses */
+
+	/*
+	 * Trap error record accesses whenever the host implements RAS. This is
+	 * a property of the hardware, not of the kernel configuration, and the
+	 * trap is what allows access_ras() to hide the registers from a guest
+	 * that has been given ID_AA64PFR0_EL1.RAS == NI.
+	 */
+	if (SYS_FIELD_GET(ID_AA64PFR0_EL1, RAS,
+			  read_sanitised_ftr_reg(SYS_ID_AA64PFR0_EL1)) !=
+	    ID_AA64PFR0_EL1_RAS_NI)
 		vcpu->arch.hcr_el2 |= HCR_EL2_TERR;
-	}
 
 	if (cpus_have_final_cap(ARM64_HAS_STAGE2_FWB))
 		vcpu->arch.hcr_el2 |= HCR_EL2_FWB;

-- 
2.25.1


